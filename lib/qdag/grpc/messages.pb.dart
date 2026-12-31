// This is a generated file - do not edit.
//
// Generated from messages.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'p2p.pb.dart' as $1;
import 'rpc.pb.dart' as $2;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

enum QDAGMessage_Payload {
  addresses,
  block,
  transaction,
  blockLocator,
  requestAddresses,
  requestRelayBlocks,
  requestTransactions,
  ibdBlock,
  invRelayBlock,
  invTransactions,
  ping,
  pong,
  verack,
  version,
  transactionNotFound,
  reject,
  pruningPointUtxoSetChunk,
  requestIBDBlocks,
  unexpectedPruningPoint,
  ibdBlockLocator,
  ibdBlockLocatorHighestHash,
  requestNextPruningPointUtxoSetChunk,
  donePruningPointUtxoSetChunks,
  ibdBlockLocatorHighestHashNotFound,
  blockWithTrustedData,
  doneBlocksWithTrustedData,
  requestPruningPointAndItsAnticone,
  blockHeaders,
  requestNextHeaders,
  doneHeaders,
  requestPruningPointUTXOSet,
  requestHeaders,
  requestBlockLocator,
  pruningPoints,
  requestPruningPointProof,
  pruningPointProof,
  ready,
  blockWithTrustedDataV4,
  trustedData,
  requestIBDChainBlockLocator,
  ibdChainBlockLocator,
  requestAnticone,
  requestNextPruningPointAndItsAnticoneBlocks,
  getCurrentNetworkRequest,
  getCurrentNetworkResponse,
  submitBlockRequest,
  submitBlockResponse,
  getBlockTemplateRequest,
  getBlockTemplateResponse,
  notifyBlockAddedRequest,
  notifyBlockAddedResponse,
  blockAddedNotification,
  getPeerAddressesRequest,
  getPeerAddressesResponse,
  getSelectedTipHashRequest,
  getSelectedTipHashResponse,
  getMempoolEntryRequest,
  getMempoolEntryResponse,
  getConnectedPeerInfoRequest,
  getConnectedPeerInfoResponse,
  addPeerRequest,
  addPeerResponse,
  submitTransactionRequest,
  submitTransactionResponse,
  notifyVirtualSelectedParentChainChangedRequest,
  notifyVirtualSelectedParentChainChangedResponse,
  virtualSelectedParentChainChangedNotification,
  getBlockRequest,
  getBlockResponse,
  getSubnetworkRequest,
  getSubnetworkResponse,
  getVirtualSelectedParentChainFromBlockRequest,
  getVirtualSelectedParentChainFromBlockResponse,
  getBlocksRequest,
  getBlocksResponse,
  getBlockCountRequest,
  getBlockCountResponse,
  getBlockDagInfoRequest,
  getBlockDagInfoResponse,
  resolveFinalityConflictRequest,
  resolveFinalityConflictResponse,
  notifyFinalityConflictsRequest,
  notifyFinalityConflictsResponse,
  finalityConflictNotification,
  finalityConflictResolvedNotification,
  getMempoolEntriesRequest,
  getMempoolEntriesResponse,
  shutDownRequest,
  shutDownResponse,
  getHeadersRequest,
  getHeadersResponse,
  notifyUtxosChangedRequest,
  notifyUtxosChangedResponse,
  utxosChangedNotification,
  getUtxosByAddressesRequest,
  getUtxosByAddressesResponse,
  getVirtualSelectedParentBlueScoreRequest,
  getVirtualSelectedParentBlueScoreResponse,
  notifyVirtualSelectedParentBlueScoreChangedRequest,
  notifyVirtualSelectedParentBlueScoreChangedResponse,
  virtualSelectedParentBlueScoreChangedNotification,
  banRequest,
  banResponse,
  unbanRequest,
  unbanResponse,
  getInfoRequest,
  getInfoResponse,
  stopNotifyingUtxosChangedRequest,
  stopNotifyingUtxosChangedResponse,
  notifyPruningPointUTXOSetOverrideRequest,
  notifyPruningPointUTXOSetOverrideResponse,
  pruningPointUTXOSetOverrideNotification,
  stopNotifyingPruningPointUTXOSetOverrideRequest,
  stopNotifyingPruningPointUTXOSetOverrideResponse,
  estimateNetworkHashesPerSecondRequest,
  estimateNetworkHashesPerSecondResponse,
  notifyVirtualDaaScoreChangedRequest,
  notifyVirtualDaaScoreChangedResponse,
  virtualDaaScoreChangedNotification,
  getBalanceByAddressRequest,
  getBalanceByAddressResponse,
  getBalancesByAddressesRequest,
  getBalancesByAddressesResponse,
  notifyNewBlockTemplateRequest,
  notifyNewBlockTemplateResponse,
  newBlockTemplateNotification,
  getMempoolEntriesByAddressesRequest,
  getMempoolEntriesByAddressesResponse,
  getCoinSupplyRequest,
  getCoinSupplyResponse,
  getBlockByTransactionIdRequest,
  getBlockByTransactionIdResponse,
  getUsableAddressesRequest,
  getUsableAddressesResponse,
  getPaginatedUtxosByAddressesRequest,
  getPaginatedUtxosByAddressesResponse,
  getTransactionStatusRequest,
  getTransactionStatusResponse,
  submitTransactionReplacementRequest,
  submitTransactionReplacementResponse,
  getFeeEstimateRequest,
  getFeeEstimateResponse,
  getWalletUtxosRequest,
  getWalletUtxosResponse,
  getChainUpdatesRequest,
  getChainUpdatesResponse,
  getPruningPointUtxosRequest,
  getPruningPointUtxosResponse,
  getBlockRewardRequest,
  getBlockRewardResponse,
  getLatestBlocksRequest,
  getLatestBlocksResponse,
  getBlocksByBlueScoreRequest,
  getBlocksByBlueScoreResponse,
  getTransactionsRequest,
  getTransactionsResponse,
  getAddressBalancesRequest,
  getAddressBalancesResponse,
  notifyDagInfoChangedRequest,
  notifyDagInfoChangedResponse,
  dagInfoChangedNotification,
  notSet
}

class QDAGMessage extends $pb.GeneratedMessage {
  factory QDAGMessage({
    $1.AddressesMessage? addresses,
    $1.BlockMessage? block,
    $1.TransactionMessage? transaction,
    $1.BlockLocatorMessage? blockLocator,
    $1.RequestAddressesMessage? requestAddresses,
    $1.RequestRelayBlocksMessage? requestRelayBlocks,
    $1.RequestTransactionsMessage? requestTransactions,
    $1.BlockMessage? ibdBlock,
    $1.InvRelayBlockMessage? invRelayBlock,
    $1.InvTransactionsMessage? invTransactions,
    $1.PingMessage? ping,
    $1.PongMessage? pong,
    $1.VerackMessage? verack,
    $1.VersionMessage? version,
    $1.TransactionNotFoundMessage? transactionNotFound,
    $1.RejectMessage? reject,
    $1.PruningPointUtxoSetChunkMessage? pruningPointUtxoSetChunk,
    $1.RequestIBDBlocksMessage? requestIBDBlocks,
    $1.UnexpectedPruningPointMessage? unexpectedPruningPoint,
    $1.IbdBlockLocatorMessage? ibdBlockLocator,
    $1.IbdBlockLocatorHighestHashMessage? ibdBlockLocatorHighestHash,
    $1.RequestNextPruningPointUtxoSetChunkMessage?
        requestNextPruningPointUtxoSetChunk,
    $1.DonePruningPointUtxoSetChunksMessage? donePruningPointUtxoSetChunks,
    $1.IbdBlockLocatorHighestHashNotFoundMessage?
        ibdBlockLocatorHighestHashNotFound,
    $1.BlockWithTrustedDataMessage? blockWithTrustedData,
    $1.DoneBlocksWithTrustedDataMessage? doneBlocksWithTrustedData,
    $1.RequestPruningPointAndItsAnticoneMessage?
        requestPruningPointAndItsAnticone,
    $1.BlockHeadersMessage? blockHeaders,
    $1.RequestNextHeadersMessage? requestNextHeaders,
    $1.DoneHeadersMessage? doneHeaders,
    $1.RequestPruningPointUTXOSetMessage? requestPruningPointUTXOSet,
    $1.RequestHeadersMessage? requestHeaders,
    $1.RequestBlockLocatorMessage? requestBlockLocator,
    $1.PruningPointsMessage? pruningPoints,
    $1.RequestPruningPointProofMessage? requestPruningPointProof,
    $1.PruningPointProofMessage? pruningPointProof,
    $1.ReadyMessage? ready,
    $1.BlockWithTrustedDataV4Message? blockWithTrustedDataV4,
    $1.TrustedDataMessage? trustedData,
    $1.RequestIBDChainBlockLocatorMessage? requestIBDChainBlockLocator,
    $1.IbdChainBlockLocatorMessage? ibdChainBlockLocator,
    $1.RequestAnticoneMessage? requestAnticone,
    $1.RequestNextPruningPointAndItsAnticoneBlocksMessage?
        requestNextPruningPointAndItsAnticoneBlocks,
    $2.GetCurrentNetworkRequestMessage? getCurrentNetworkRequest,
    $2.GetCurrentNetworkResponseMessage? getCurrentNetworkResponse,
    $2.SubmitBlockRequestMessage? submitBlockRequest,
    $2.SubmitBlockResponseMessage? submitBlockResponse,
    $2.GetBlockTemplateRequestMessage? getBlockTemplateRequest,
    $2.GetBlockTemplateResponseMessage? getBlockTemplateResponse,
    $2.NotifyBlockAddedRequestMessage? notifyBlockAddedRequest,
    $2.NotifyBlockAddedResponseMessage? notifyBlockAddedResponse,
    $2.BlockAddedNotificationMessage? blockAddedNotification,
    $2.GetPeerAddressesRequestMessage? getPeerAddressesRequest,
    $2.GetPeerAddressesResponseMessage? getPeerAddressesResponse,
    $2.GetSelectedTipHashRequestMessage? getSelectedTipHashRequest,
    $2.GetSelectedTipHashResponseMessage? getSelectedTipHashResponse,
    $2.GetMempoolEntryRequestMessage? getMempoolEntryRequest,
    $2.GetMempoolEntryResponseMessage? getMempoolEntryResponse,
    $2.GetConnectedPeerInfoRequestMessage? getConnectedPeerInfoRequest,
    $2.GetConnectedPeerInfoResponseMessage? getConnectedPeerInfoResponse,
    $2.AddPeerRequestMessage? addPeerRequest,
    $2.AddPeerResponseMessage? addPeerResponse,
    $2.SubmitTransactionRequestMessage? submitTransactionRequest,
    $2.SubmitTransactionResponseMessage? submitTransactionResponse,
    $2.NotifyVirtualSelectedParentChainChangedRequestMessage?
        notifyVirtualSelectedParentChainChangedRequest,
    $2.NotifyVirtualSelectedParentChainChangedResponseMessage?
        notifyVirtualSelectedParentChainChangedResponse,
    $2.VirtualSelectedParentChainChangedNotificationMessage?
        virtualSelectedParentChainChangedNotification,
    $2.GetBlockRequestMessage? getBlockRequest,
    $2.GetBlockResponseMessage? getBlockResponse,
    $2.GetSubnetworkRequestMessage? getSubnetworkRequest,
    $2.GetSubnetworkResponseMessage? getSubnetworkResponse,
    $2.GetVirtualSelectedParentChainFromBlockRequestMessage?
        getVirtualSelectedParentChainFromBlockRequest,
    $2.GetVirtualSelectedParentChainFromBlockResponseMessage?
        getVirtualSelectedParentChainFromBlockResponse,
    $2.GetBlocksRequestMessage? getBlocksRequest,
    $2.GetBlocksResponseMessage? getBlocksResponse,
    $2.GetBlockCountRequestMessage? getBlockCountRequest,
    $2.GetBlockCountResponseMessage? getBlockCountResponse,
    $2.GetBlockDagInfoRequestMessage? getBlockDagInfoRequest,
    $2.GetBlockDagInfoResponseMessage? getBlockDagInfoResponse,
    $2.ResolveFinalityConflictRequestMessage? resolveFinalityConflictRequest,
    $2.ResolveFinalityConflictResponseMessage? resolveFinalityConflictResponse,
    $2.NotifyFinalityConflictsRequestMessage? notifyFinalityConflictsRequest,
    $2.NotifyFinalityConflictsResponseMessage? notifyFinalityConflictsResponse,
    $2.FinalityConflictNotificationMessage? finalityConflictNotification,
    $2.FinalityConflictResolvedNotificationMessage?
        finalityConflictResolvedNotification,
    $2.GetMempoolEntriesRequestMessage? getMempoolEntriesRequest,
    $2.GetMempoolEntriesResponseMessage? getMempoolEntriesResponse,
    $2.ShutDownRequestMessage? shutDownRequest,
    $2.ShutDownResponseMessage? shutDownResponse,
    $2.GetHeadersRequestMessage? getHeadersRequest,
    $2.GetHeadersResponseMessage? getHeadersResponse,
    $2.NotifyUtxosChangedRequestMessage? notifyUtxosChangedRequest,
    $2.NotifyUtxosChangedResponseMessage? notifyUtxosChangedResponse,
    $2.UtxosChangedNotificationMessage? utxosChangedNotification,
    $2.GetUtxosByAddressesRequestMessage? getUtxosByAddressesRequest,
    $2.GetUtxosByAddressesResponseMessage? getUtxosByAddressesResponse,
    $2.GetVirtualSelectedParentBlueScoreRequestMessage?
        getVirtualSelectedParentBlueScoreRequest,
    $2.GetVirtualSelectedParentBlueScoreResponseMessage?
        getVirtualSelectedParentBlueScoreResponse,
    $2.NotifyVirtualSelectedParentBlueScoreChangedRequestMessage?
        notifyVirtualSelectedParentBlueScoreChangedRequest,
    $2.NotifyVirtualSelectedParentBlueScoreChangedResponseMessage?
        notifyVirtualSelectedParentBlueScoreChangedResponse,
    $2.VirtualSelectedParentBlueScoreChangedNotificationMessage?
        virtualSelectedParentBlueScoreChangedNotification,
    $2.BanRequestMessage? banRequest,
    $2.BanResponseMessage? banResponse,
    $2.UnbanRequestMessage? unbanRequest,
    $2.UnbanResponseMessage? unbanResponse,
    $2.GetInfoRequestMessage? getInfoRequest,
    $2.GetInfoResponseMessage? getInfoResponse,
    $2.StopNotifyingUtxosChangedRequestMessage?
        stopNotifyingUtxosChangedRequest,
    $2.StopNotifyingUtxosChangedResponseMessage?
        stopNotifyingUtxosChangedResponse,
    $2.NotifyPruningPointUTXOSetOverrideRequestMessage?
        notifyPruningPointUTXOSetOverrideRequest,
    $2.NotifyPruningPointUTXOSetOverrideResponseMessage?
        notifyPruningPointUTXOSetOverrideResponse,
    $2.PruningPointUTXOSetOverrideNotificationMessage?
        pruningPointUTXOSetOverrideNotification,
    $2.StopNotifyingPruningPointUTXOSetOverrideRequestMessage?
        stopNotifyingPruningPointUTXOSetOverrideRequest,
    $2.StopNotifyingPruningPointUTXOSetOverrideResponseMessage?
        stopNotifyingPruningPointUTXOSetOverrideResponse,
    $2.EstimateNetworkHashesPerSecondRequestMessage?
        estimateNetworkHashesPerSecondRequest,
    $2.EstimateNetworkHashesPerSecondResponseMessage?
        estimateNetworkHashesPerSecondResponse,
    $2.NotifyVirtualDaaScoreChangedRequestMessage?
        notifyVirtualDaaScoreChangedRequest,
    $2.NotifyVirtualDaaScoreChangedResponseMessage?
        notifyVirtualDaaScoreChangedResponse,
    $2.VirtualDaaScoreChangedNotificationMessage?
        virtualDaaScoreChangedNotification,
    $2.GetBalanceByAddressRequestMessage? getBalanceByAddressRequest,
    $2.GetBalanceByAddressResponseMessage? getBalanceByAddressResponse,
    $2.GetBalancesByAddressesRequestMessage? getBalancesByAddressesRequest,
    $2.GetBalancesByAddressesResponseMessage? getBalancesByAddressesResponse,
    $2.NotifyNewBlockTemplateRequestMessage? notifyNewBlockTemplateRequest,
    $2.NotifyNewBlockTemplateResponseMessage? notifyNewBlockTemplateResponse,
    $2.NewBlockTemplateNotificationMessage? newBlockTemplateNotification,
    $2.GetMempoolEntriesByAddressesRequestMessage?
        getMempoolEntriesByAddressesRequest,
    $2.GetMempoolEntriesByAddressesResponseMessage?
        getMempoolEntriesByAddressesResponse,
    $2.GetCoinSupplyRequestMessage? getCoinSupplyRequest,
    $2.GetCoinSupplyResponseMessage? getCoinSupplyResponse,
    $2.GetBlockByTransactionIDRequestMessage? getBlockByTransactionIdRequest,
    $2.GetBlockByTransactionIDResponseMessage? getBlockByTransactionIdResponse,
    $2.GetUsableAddressesRequestMessage? getUsableAddressesRequest,
    $2.GetUsableAddressesResponseMessage? getUsableAddressesResponse,
    $2.GetPaginatedUtxosByAddressesRequestMessage?
        getPaginatedUtxosByAddressesRequest,
    $2.GetPaginatedUtxosByAddressesResponseMessage?
        getPaginatedUtxosByAddressesResponse,
    $2.GetTransactionStatusRequestMessage? getTransactionStatusRequest,
    $2.GetTransactionStatusResponseMessage? getTransactionStatusResponse,
    $2.SubmitTransactionReplacementRequestMessage?
        submitTransactionReplacementRequest,
    $2.SubmitTransactionReplacementResponseMessage?
        submitTransactionReplacementResponse,
    $2.GetFeeEstimateRequestMessage? getFeeEstimateRequest,
    $2.GetFeeEstimateResponseMessage? getFeeEstimateResponse,
    $2.GetWalletUtxosRequestMessage? getWalletUtxosRequest,
    $2.GetWalletUtxosResponseMessage? getWalletUtxosResponse,
    $2.GetChainUpdatesRequestMessage? getChainUpdatesRequest,
    $2.GetChainUpdatesResponseMessage? getChainUpdatesResponse,
    $2.GetPruningPointUtxosRequestMessage? getPruningPointUtxosRequest,
    $2.GetPruningPointUtxosResponseMessage? getPruningPointUtxosResponse,
    $2.GetBlockRewardRequestMessage? getBlockRewardRequest,
    $2.GetBlockRewardResponseMessage? getBlockRewardResponse,
    $2.GetLatestBlocksRequestMessage? getLatestBlocksRequest,
    $2.GetLatestBlocksResponseMessage? getLatestBlocksResponse,
    $2.GetBlocksByBlueScoreRequestMessage? getBlocksByBlueScoreRequest,
    $2.GetBlocksByBlueScoreResponseMessage? getBlocksByBlueScoreResponse,
    $2.GetTransactionsRequestMessage? getTransactionsRequest,
    $2.GetTransactionsResponseMessage? getTransactionsResponse,
    $2.GetAddressBalancesRequestMessage? getAddressBalancesRequest,
    $2.GetAddressBalancesResponseMessage? getAddressBalancesResponse,
    $2.NotifyDagInfoChangedRequestMessage? notifyDagInfoChangedRequest,
    $2.NotifyDagInfoChangedResponseMessage? notifyDagInfoChangedResponse,
    $2.DagInfoChangedNotificationMessage? dagInfoChangedNotification,
  }) {
    final result = create();
    if (addresses != null) result.addresses = addresses;
    if (block != null) result.block = block;
    if (transaction != null) result.transaction = transaction;
    if (blockLocator != null) result.blockLocator = blockLocator;
    if (requestAddresses != null) result.requestAddresses = requestAddresses;
    if (requestRelayBlocks != null)
      result.requestRelayBlocks = requestRelayBlocks;
    if (requestTransactions != null)
      result.requestTransactions = requestTransactions;
    if (ibdBlock != null) result.ibdBlock = ibdBlock;
    if (invRelayBlock != null) result.invRelayBlock = invRelayBlock;
    if (invTransactions != null) result.invTransactions = invTransactions;
    if (ping != null) result.ping = ping;
    if (pong != null) result.pong = pong;
    if (verack != null) result.verack = verack;
    if (version != null) result.version = version;
    if (transactionNotFound != null)
      result.transactionNotFound = transactionNotFound;
    if (reject != null) result.reject = reject;
    if (pruningPointUtxoSetChunk != null)
      result.pruningPointUtxoSetChunk = pruningPointUtxoSetChunk;
    if (requestIBDBlocks != null) result.requestIBDBlocks = requestIBDBlocks;
    if (unexpectedPruningPoint != null)
      result.unexpectedPruningPoint = unexpectedPruningPoint;
    if (ibdBlockLocator != null) result.ibdBlockLocator = ibdBlockLocator;
    if (ibdBlockLocatorHighestHash != null)
      result.ibdBlockLocatorHighestHash = ibdBlockLocatorHighestHash;
    if (requestNextPruningPointUtxoSetChunk != null)
      result.requestNextPruningPointUtxoSetChunk =
          requestNextPruningPointUtxoSetChunk;
    if (donePruningPointUtxoSetChunks != null)
      result.donePruningPointUtxoSetChunks = donePruningPointUtxoSetChunks;
    if (ibdBlockLocatorHighestHashNotFound != null)
      result.ibdBlockLocatorHighestHashNotFound =
          ibdBlockLocatorHighestHashNotFound;
    if (blockWithTrustedData != null)
      result.blockWithTrustedData = blockWithTrustedData;
    if (doneBlocksWithTrustedData != null)
      result.doneBlocksWithTrustedData = doneBlocksWithTrustedData;
    if (requestPruningPointAndItsAnticone != null)
      result.requestPruningPointAndItsAnticone =
          requestPruningPointAndItsAnticone;
    if (blockHeaders != null) result.blockHeaders = blockHeaders;
    if (requestNextHeaders != null)
      result.requestNextHeaders = requestNextHeaders;
    if (doneHeaders != null) result.doneHeaders = doneHeaders;
    if (requestPruningPointUTXOSet != null)
      result.requestPruningPointUTXOSet = requestPruningPointUTXOSet;
    if (requestHeaders != null) result.requestHeaders = requestHeaders;
    if (requestBlockLocator != null)
      result.requestBlockLocator = requestBlockLocator;
    if (pruningPoints != null) result.pruningPoints = pruningPoints;
    if (requestPruningPointProof != null)
      result.requestPruningPointProof = requestPruningPointProof;
    if (pruningPointProof != null) result.pruningPointProof = pruningPointProof;
    if (ready != null) result.ready = ready;
    if (blockWithTrustedDataV4 != null)
      result.blockWithTrustedDataV4 = blockWithTrustedDataV4;
    if (trustedData != null) result.trustedData = trustedData;
    if (requestIBDChainBlockLocator != null)
      result.requestIBDChainBlockLocator = requestIBDChainBlockLocator;
    if (ibdChainBlockLocator != null)
      result.ibdChainBlockLocator = ibdChainBlockLocator;
    if (requestAnticone != null) result.requestAnticone = requestAnticone;
    if (requestNextPruningPointAndItsAnticoneBlocks != null)
      result.requestNextPruningPointAndItsAnticoneBlocks =
          requestNextPruningPointAndItsAnticoneBlocks;
    if (getCurrentNetworkRequest != null)
      result.getCurrentNetworkRequest = getCurrentNetworkRequest;
    if (getCurrentNetworkResponse != null)
      result.getCurrentNetworkResponse = getCurrentNetworkResponse;
    if (submitBlockRequest != null)
      result.submitBlockRequest = submitBlockRequest;
    if (submitBlockResponse != null)
      result.submitBlockResponse = submitBlockResponse;
    if (getBlockTemplateRequest != null)
      result.getBlockTemplateRequest = getBlockTemplateRequest;
    if (getBlockTemplateResponse != null)
      result.getBlockTemplateResponse = getBlockTemplateResponse;
    if (notifyBlockAddedRequest != null)
      result.notifyBlockAddedRequest = notifyBlockAddedRequest;
    if (notifyBlockAddedResponse != null)
      result.notifyBlockAddedResponse = notifyBlockAddedResponse;
    if (blockAddedNotification != null)
      result.blockAddedNotification = blockAddedNotification;
    if (getPeerAddressesRequest != null)
      result.getPeerAddressesRequest = getPeerAddressesRequest;
    if (getPeerAddressesResponse != null)
      result.getPeerAddressesResponse = getPeerAddressesResponse;
    if (getSelectedTipHashRequest != null)
      result.getSelectedTipHashRequest = getSelectedTipHashRequest;
    if (getSelectedTipHashResponse != null)
      result.getSelectedTipHashResponse = getSelectedTipHashResponse;
    if (getMempoolEntryRequest != null)
      result.getMempoolEntryRequest = getMempoolEntryRequest;
    if (getMempoolEntryResponse != null)
      result.getMempoolEntryResponse = getMempoolEntryResponse;
    if (getConnectedPeerInfoRequest != null)
      result.getConnectedPeerInfoRequest = getConnectedPeerInfoRequest;
    if (getConnectedPeerInfoResponse != null)
      result.getConnectedPeerInfoResponse = getConnectedPeerInfoResponse;
    if (addPeerRequest != null) result.addPeerRequest = addPeerRequest;
    if (addPeerResponse != null) result.addPeerResponse = addPeerResponse;
    if (submitTransactionRequest != null)
      result.submitTransactionRequest = submitTransactionRequest;
    if (submitTransactionResponse != null)
      result.submitTransactionResponse = submitTransactionResponse;
    if (notifyVirtualSelectedParentChainChangedRequest != null)
      result.notifyVirtualSelectedParentChainChangedRequest =
          notifyVirtualSelectedParentChainChangedRequest;
    if (notifyVirtualSelectedParentChainChangedResponse != null)
      result.notifyVirtualSelectedParentChainChangedResponse =
          notifyVirtualSelectedParentChainChangedResponse;
    if (virtualSelectedParentChainChangedNotification != null)
      result.virtualSelectedParentChainChangedNotification =
          virtualSelectedParentChainChangedNotification;
    if (getBlockRequest != null) result.getBlockRequest = getBlockRequest;
    if (getBlockResponse != null) result.getBlockResponse = getBlockResponse;
    if (getSubnetworkRequest != null)
      result.getSubnetworkRequest = getSubnetworkRequest;
    if (getSubnetworkResponse != null)
      result.getSubnetworkResponse = getSubnetworkResponse;
    if (getVirtualSelectedParentChainFromBlockRequest != null)
      result.getVirtualSelectedParentChainFromBlockRequest =
          getVirtualSelectedParentChainFromBlockRequest;
    if (getVirtualSelectedParentChainFromBlockResponse != null)
      result.getVirtualSelectedParentChainFromBlockResponse =
          getVirtualSelectedParentChainFromBlockResponse;
    if (getBlocksRequest != null) result.getBlocksRequest = getBlocksRequest;
    if (getBlocksResponse != null) result.getBlocksResponse = getBlocksResponse;
    if (getBlockCountRequest != null)
      result.getBlockCountRequest = getBlockCountRequest;
    if (getBlockCountResponse != null)
      result.getBlockCountResponse = getBlockCountResponse;
    if (getBlockDagInfoRequest != null)
      result.getBlockDagInfoRequest = getBlockDagInfoRequest;
    if (getBlockDagInfoResponse != null)
      result.getBlockDagInfoResponse = getBlockDagInfoResponse;
    if (resolveFinalityConflictRequest != null)
      result.resolveFinalityConflictRequest = resolveFinalityConflictRequest;
    if (resolveFinalityConflictResponse != null)
      result.resolveFinalityConflictResponse = resolveFinalityConflictResponse;
    if (notifyFinalityConflictsRequest != null)
      result.notifyFinalityConflictsRequest = notifyFinalityConflictsRequest;
    if (notifyFinalityConflictsResponse != null)
      result.notifyFinalityConflictsResponse = notifyFinalityConflictsResponse;
    if (finalityConflictNotification != null)
      result.finalityConflictNotification = finalityConflictNotification;
    if (finalityConflictResolvedNotification != null)
      result.finalityConflictResolvedNotification =
          finalityConflictResolvedNotification;
    if (getMempoolEntriesRequest != null)
      result.getMempoolEntriesRequest = getMempoolEntriesRequest;
    if (getMempoolEntriesResponse != null)
      result.getMempoolEntriesResponse = getMempoolEntriesResponse;
    if (shutDownRequest != null) result.shutDownRequest = shutDownRequest;
    if (shutDownResponse != null) result.shutDownResponse = shutDownResponse;
    if (getHeadersRequest != null) result.getHeadersRequest = getHeadersRequest;
    if (getHeadersResponse != null)
      result.getHeadersResponse = getHeadersResponse;
    if (notifyUtxosChangedRequest != null)
      result.notifyUtxosChangedRequest = notifyUtxosChangedRequest;
    if (notifyUtxosChangedResponse != null)
      result.notifyUtxosChangedResponse = notifyUtxosChangedResponse;
    if (utxosChangedNotification != null)
      result.utxosChangedNotification = utxosChangedNotification;
    if (getUtxosByAddressesRequest != null)
      result.getUtxosByAddressesRequest = getUtxosByAddressesRequest;
    if (getUtxosByAddressesResponse != null)
      result.getUtxosByAddressesResponse = getUtxosByAddressesResponse;
    if (getVirtualSelectedParentBlueScoreRequest != null)
      result.getVirtualSelectedParentBlueScoreRequest =
          getVirtualSelectedParentBlueScoreRequest;
    if (getVirtualSelectedParentBlueScoreResponse != null)
      result.getVirtualSelectedParentBlueScoreResponse =
          getVirtualSelectedParentBlueScoreResponse;
    if (notifyVirtualSelectedParentBlueScoreChangedRequest != null)
      result.notifyVirtualSelectedParentBlueScoreChangedRequest =
          notifyVirtualSelectedParentBlueScoreChangedRequest;
    if (notifyVirtualSelectedParentBlueScoreChangedResponse != null)
      result.notifyVirtualSelectedParentBlueScoreChangedResponse =
          notifyVirtualSelectedParentBlueScoreChangedResponse;
    if (virtualSelectedParentBlueScoreChangedNotification != null)
      result.virtualSelectedParentBlueScoreChangedNotification =
          virtualSelectedParentBlueScoreChangedNotification;
    if (banRequest != null) result.banRequest = banRequest;
    if (banResponse != null) result.banResponse = banResponse;
    if (unbanRequest != null) result.unbanRequest = unbanRequest;
    if (unbanResponse != null) result.unbanResponse = unbanResponse;
    if (getInfoRequest != null) result.getInfoRequest = getInfoRequest;
    if (getInfoResponse != null) result.getInfoResponse = getInfoResponse;
    if (stopNotifyingUtxosChangedRequest != null)
      result.stopNotifyingUtxosChangedRequest =
          stopNotifyingUtxosChangedRequest;
    if (stopNotifyingUtxosChangedResponse != null)
      result.stopNotifyingUtxosChangedResponse =
          stopNotifyingUtxosChangedResponse;
    if (notifyPruningPointUTXOSetOverrideRequest != null)
      result.notifyPruningPointUTXOSetOverrideRequest =
          notifyPruningPointUTXOSetOverrideRequest;
    if (notifyPruningPointUTXOSetOverrideResponse != null)
      result.notifyPruningPointUTXOSetOverrideResponse =
          notifyPruningPointUTXOSetOverrideResponse;
    if (pruningPointUTXOSetOverrideNotification != null)
      result.pruningPointUTXOSetOverrideNotification =
          pruningPointUTXOSetOverrideNotification;
    if (stopNotifyingPruningPointUTXOSetOverrideRequest != null)
      result.stopNotifyingPruningPointUTXOSetOverrideRequest =
          stopNotifyingPruningPointUTXOSetOverrideRequest;
    if (stopNotifyingPruningPointUTXOSetOverrideResponse != null)
      result.stopNotifyingPruningPointUTXOSetOverrideResponse =
          stopNotifyingPruningPointUTXOSetOverrideResponse;
    if (estimateNetworkHashesPerSecondRequest != null)
      result.estimateNetworkHashesPerSecondRequest =
          estimateNetworkHashesPerSecondRequest;
    if (estimateNetworkHashesPerSecondResponse != null)
      result.estimateNetworkHashesPerSecondResponse =
          estimateNetworkHashesPerSecondResponse;
    if (notifyVirtualDaaScoreChangedRequest != null)
      result.notifyVirtualDaaScoreChangedRequest =
          notifyVirtualDaaScoreChangedRequest;
    if (notifyVirtualDaaScoreChangedResponse != null)
      result.notifyVirtualDaaScoreChangedResponse =
          notifyVirtualDaaScoreChangedResponse;
    if (virtualDaaScoreChangedNotification != null)
      result.virtualDaaScoreChangedNotification =
          virtualDaaScoreChangedNotification;
    if (getBalanceByAddressRequest != null)
      result.getBalanceByAddressRequest = getBalanceByAddressRequest;
    if (getBalanceByAddressResponse != null)
      result.getBalanceByAddressResponse = getBalanceByAddressResponse;
    if (getBalancesByAddressesRequest != null)
      result.getBalancesByAddressesRequest = getBalancesByAddressesRequest;
    if (getBalancesByAddressesResponse != null)
      result.getBalancesByAddressesResponse = getBalancesByAddressesResponse;
    if (notifyNewBlockTemplateRequest != null)
      result.notifyNewBlockTemplateRequest = notifyNewBlockTemplateRequest;
    if (notifyNewBlockTemplateResponse != null)
      result.notifyNewBlockTemplateResponse = notifyNewBlockTemplateResponse;
    if (newBlockTemplateNotification != null)
      result.newBlockTemplateNotification = newBlockTemplateNotification;
    if (getMempoolEntriesByAddressesRequest != null)
      result.getMempoolEntriesByAddressesRequest =
          getMempoolEntriesByAddressesRequest;
    if (getMempoolEntriesByAddressesResponse != null)
      result.getMempoolEntriesByAddressesResponse =
          getMempoolEntriesByAddressesResponse;
    if (getCoinSupplyRequest != null)
      result.getCoinSupplyRequest = getCoinSupplyRequest;
    if (getCoinSupplyResponse != null)
      result.getCoinSupplyResponse = getCoinSupplyResponse;
    if (getBlockByTransactionIdRequest != null)
      result.getBlockByTransactionIdRequest = getBlockByTransactionIdRequest;
    if (getBlockByTransactionIdResponse != null)
      result.getBlockByTransactionIdResponse = getBlockByTransactionIdResponse;
    if (getUsableAddressesRequest != null)
      result.getUsableAddressesRequest = getUsableAddressesRequest;
    if (getUsableAddressesResponse != null)
      result.getUsableAddressesResponse = getUsableAddressesResponse;
    if (getPaginatedUtxosByAddressesRequest != null)
      result.getPaginatedUtxosByAddressesRequest =
          getPaginatedUtxosByAddressesRequest;
    if (getPaginatedUtxosByAddressesResponse != null)
      result.getPaginatedUtxosByAddressesResponse =
          getPaginatedUtxosByAddressesResponse;
    if (getTransactionStatusRequest != null)
      result.getTransactionStatusRequest = getTransactionStatusRequest;
    if (getTransactionStatusResponse != null)
      result.getTransactionStatusResponse = getTransactionStatusResponse;
    if (submitTransactionReplacementRequest != null)
      result.submitTransactionReplacementRequest =
          submitTransactionReplacementRequest;
    if (submitTransactionReplacementResponse != null)
      result.submitTransactionReplacementResponse =
          submitTransactionReplacementResponse;
    if (getFeeEstimateRequest != null)
      result.getFeeEstimateRequest = getFeeEstimateRequest;
    if (getFeeEstimateResponse != null)
      result.getFeeEstimateResponse = getFeeEstimateResponse;
    if (getWalletUtxosRequest != null)
      result.getWalletUtxosRequest = getWalletUtxosRequest;
    if (getWalletUtxosResponse != null)
      result.getWalletUtxosResponse = getWalletUtxosResponse;
    if (getChainUpdatesRequest != null)
      result.getChainUpdatesRequest = getChainUpdatesRequest;
    if (getChainUpdatesResponse != null)
      result.getChainUpdatesResponse = getChainUpdatesResponse;
    if (getPruningPointUtxosRequest != null)
      result.getPruningPointUtxosRequest = getPruningPointUtxosRequest;
    if (getPruningPointUtxosResponse != null)
      result.getPruningPointUtxosResponse = getPruningPointUtxosResponse;
    if (getBlockRewardRequest != null)
      result.getBlockRewardRequest = getBlockRewardRequest;
    if (getBlockRewardResponse != null)
      result.getBlockRewardResponse = getBlockRewardResponse;
    if (getLatestBlocksRequest != null)
      result.getLatestBlocksRequest = getLatestBlocksRequest;
    if (getLatestBlocksResponse != null)
      result.getLatestBlocksResponse = getLatestBlocksResponse;
    if (getBlocksByBlueScoreRequest != null)
      result.getBlocksByBlueScoreRequest = getBlocksByBlueScoreRequest;
    if (getBlocksByBlueScoreResponse != null)
      result.getBlocksByBlueScoreResponse = getBlocksByBlueScoreResponse;
    if (getTransactionsRequest != null)
      result.getTransactionsRequest = getTransactionsRequest;
    if (getTransactionsResponse != null)
      result.getTransactionsResponse = getTransactionsResponse;
    if (getAddressBalancesRequest != null)
      result.getAddressBalancesRequest = getAddressBalancesRequest;
    if (getAddressBalancesResponse != null)
      result.getAddressBalancesResponse = getAddressBalancesResponse;
    if (notifyDagInfoChangedRequest != null)
      result.notifyDagInfoChangedRequest = notifyDagInfoChangedRequest;
    if (notifyDagInfoChangedResponse != null)
      result.notifyDagInfoChangedResponse = notifyDagInfoChangedResponse;
    if (dagInfoChangedNotification != null)
      result.dagInfoChangedNotification = dagInfoChangedNotification;
    return result;
  }

  QDAGMessage._();

  factory QDAGMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory QDAGMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, QDAGMessage_Payload>
      _QDAGMessage_PayloadByTag = {
    1: QDAGMessage_Payload.addresses,
    2: QDAGMessage_Payload.block,
    3: QDAGMessage_Payload.transaction,
    5: QDAGMessage_Payload.blockLocator,
    6: QDAGMessage_Payload.requestAddresses,
    10: QDAGMessage_Payload.requestRelayBlocks,
    12: QDAGMessage_Payload.requestTransactions,
    13: QDAGMessage_Payload.ibdBlock,
    14: QDAGMessage_Payload.invRelayBlock,
    15: QDAGMessage_Payload.invTransactions,
    16: QDAGMessage_Payload.ping,
    17: QDAGMessage_Payload.pong,
    19: QDAGMessage_Payload.verack,
    20: QDAGMessage_Payload.version,
    21: QDAGMessage_Payload.transactionNotFound,
    22: QDAGMessage_Payload.reject,
    25: QDAGMessage_Payload.pruningPointUtxoSetChunk,
    26: QDAGMessage_Payload.requestIBDBlocks,
    27: QDAGMessage_Payload.unexpectedPruningPoint,
    30: QDAGMessage_Payload.ibdBlockLocator,
    31: QDAGMessage_Payload.ibdBlockLocatorHighestHash,
    33: QDAGMessage_Payload.requestNextPruningPointUtxoSetChunk,
    34: QDAGMessage_Payload.donePruningPointUtxoSetChunks,
    35: QDAGMessage_Payload.ibdBlockLocatorHighestHashNotFound,
    36: QDAGMessage_Payload.blockWithTrustedData,
    37: QDAGMessage_Payload.doneBlocksWithTrustedData,
    40: QDAGMessage_Payload.requestPruningPointAndItsAnticone,
    41: QDAGMessage_Payload.blockHeaders,
    42: QDAGMessage_Payload.requestNextHeaders,
    43: QDAGMessage_Payload.doneHeaders,
    44: QDAGMessage_Payload.requestPruningPointUTXOSet,
    45: QDAGMessage_Payload.requestHeaders,
    46: QDAGMessage_Payload.requestBlockLocator,
    47: QDAGMessage_Payload.pruningPoints,
    48: QDAGMessage_Payload.requestPruningPointProof,
    49: QDAGMessage_Payload.pruningPointProof,
    50: QDAGMessage_Payload.ready,
    51: QDAGMessage_Payload.blockWithTrustedDataV4,
    52: QDAGMessage_Payload.trustedData,
    53: QDAGMessage_Payload.requestIBDChainBlockLocator,
    54: QDAGMessage_Payload.ibdChainBlockLocator,
    55: QDAGMessage_Payload.requestAnticone,
    56: QDAGMessage_Payload.requestNextPruningPointAndItsAnticoneBlocks,
    1001: QDAGMessage_Payload.getCurrentNetworkRequest,
    1002: QDAGMessage_Payload.getCurrentNetworkResponse,
    1003: QDAGMessage_Payload.submitBlockRequest,
    1004: QDAGMessage_Payload.submitBlockResponse,
    1005: QDAGMessage_Payload.getBlockTemplateRequest,
    1006: QDAGMessage_Payload.getBlockTemplateResponse,
    1007: QDAGMessage_Payload.notifyBlockAddedRequest,
    1008: QDAGMessage_Payload.notifyBlockAddedResponse,
    1009: QDAGMessage_Payload.blockAddedNotification,
    1010: QDAGMessage_Payload.getPeerAddressesRequest,
    1011: QDAGMessage_Payload.getPeerAddressesResponse,
    1012: QDAGMessage_Payload.getSelectedTipHashRequest,
    1013: QDAGMessage_Payload.getSelectedTipHashResponse,
    1014: QDAGMessage_Payload.getMempoolEntryRequest,
    1015: QDAGMessage_Payload.getMempoolEntryResponse,
    1016: QDAGMessage_Payload.getConnectedPeerInfoRequest,
    1017: QDAGMessage_Payload.getConnectedPeerInfoResponse,
    1018: QDAGMessage_Payload.addPeerRequest,
    1019: QDAGMessage_Payload.addPeerResponse,
    1020: QDAGMessage_Payload.submitTransactionRequest,
    1021: QDAGMessage_Payload.submitTransactionResponse,
    1022: QDAGMessage_Payload.notifyVirtualSelectedParentChainChangedRequest,
    1023: QDAGMessage_Payload.notifyVirtualSelectedParentChainChangedResponse,
    1024: QDAGMessage_Payload.virtualSelectedParentChainChangedNotification,
    1025: QDAGMessage_Payload.getBlockRequest,
    1026: QDAGMessage_Payload.getBlockResponse,
    1027: QDAGMessage_Payload.getSubnetworkRequest,
    1028: QDAGMessage_Payload.getSubnetworkResponse,
    1029: QDAGMessage_Payload.getVirtualSelectedParentChainFromBlockRequest,
    1030: QDAGMessage_Payload.getVirtualSelectedParentChainFromBlockResponse,
    1031: QDAGMessage_Payload.getBlocksRequest,
    1032: QDAGMessage_Payload.getBlocksResponse,
    1033: QDAGMessage_Payload.getBlockCountRequest,
    1034: QDAGMessage_Payload.getBlockCountResponse,
    1035: QDAGMessage_Payload.getBlockDagInfoRequest,
    1036: QDAGMessage_Payload.getBlockDagInfoResponse,
    1037: QDAGMessage_Payload.resolveFinalityConflictRequest,
    1038: QDAGMessage_Payload.resolveFinalityConflictResponse,
    1039: QDAGMessage_Payload.notifyFinalityConflictsRequest,
    1040: QDAGMessage_Payload.notifyFinalityConflictsResponse,
    1041: QDAGMessage_Payload.finalityConflictNotification,
    1042: QDAGMessage_Payload.finalityConflictResolvedNotification,
    1043: QDAGMessage_Payload.getMempoolEntriesRequest,
    1044: QDAGMessage_Payload.getMempoolEntriesResponse,
    1045: QDAGMessage_Payload.shutDownRequest,
    1046: QDAGMessage_Payload.shutDownResponse,
    1047: QDAGMessage_Payload.getHeadersRequest,
    1048: QDAGMessage_Payload.getHeadersResponse,
    1049: QDAGMessage_Payload.notifyUtxosChangedRequest,
    1050: QDAGMessage_Payload.notifyUtxosChangedResponse,
    1051: QDAGMessage_Payload.utxosChangedNotification,
    1052: QDAGMessage_Payload.getUtxosByAddressesRequest,
    1053: QDAGMessage_Payload.getUtxosByAddressesResponse,
    1054: QDAGMessage_Payload.getVirtualSelectedParentBlueScoreRequest,
    1055: QDAGMessage_Payload.getVirtualSelectedParentBlueScoreResponse,
    1056:
        QDAGMessage_Payload.notifyVirtualSelectedParentBlueScoreChangedRequest,
    1057:
        QDAGMessage_Payload.notifyVirtualSelectedParentBlueScoreChangedResponse,
    1058: QDAGMessage_Payload.virtualSelectedParentBlueScoreChangedNotification,
    1059: QDAGMessage_Payload.banRequest,
    1060: QDAGMessage_Payload.banResponse,
    1061: QDAGMessage_Payload.unbanRequest,
    1062: QDAGMessage_Payload.unbanResponse,
    1063: QDAGMessage_Payload.getInfoRequest,
    1064: QDAGMessage_Payload.getInfoResponse,
    1065: QDAGMessage_Payload.stopNotifyingUtxosChangedRequest,
    1066: QDAGMessage_Payload.stopNotifyingUtxosChangedResponse,
    1067: QDAGMessage_Payload.notifyPruningPointUTXOSetOverrideRequest,
    1068: QDAGMessage_Payload.notifyPruningPointUTXOSetOverrideResponse,
    1069: QDAGMessage_Payload.pruningPointUTXOSetOverrideNotification,
    1070: QDAGMessage_Payload.stopNotifyingPruningPointUTXOSetOverrideRequest,
    1071: QDAGMessage_Payload.stopNotifyingPruningPointUTXOSetOverrideResponse,
    1072: QDAGMessage_Payload.estimateNetworkHashesPerSecondRequest,
    1073: QDAGMessage_Payload.estimateNetworkHashesPerSecondResponse,
    1074: QDAGMessage_Payload.notifyVirtualDaaScoreChangedRequest,
    1075: QDAGMessage_Payload.notifyVirtualDaaScoreChangedResponse,
    1076: QDAGMessage_Payload.virtualDaaScoreChangedNotification,
    1077: QDAGMessage_Payload.getBalanceByAddressRequest,
    1078: QDAGMessage_Payload.getBalanceByAddressResponse,
    1079: QDAGMessage_Payload.getBalancesByAddressesRequest,
    1080: QDAGMessage_Payload.getBalancesByAddressesResponse,
    1081: QDAGMessage_Payload.notifyNewBlockTemplateRequest,
    1082: QDAGMessage_Payload.notifyNewBlockTemplateResponse,
    1083: QDAGMessage_Payload.newBlockTemplateNotification,
    1084: QDAGMessage_Payload.getMempoolEntriesByAddressesRequest,
    1085: QDAGMessage_Payload.getMempoolEntriesByAddressesResponse,
    1086: QDAGMessage_Payload.getCoinSupplyRequest,
    1087: QDAGMessage_Payload.getCoinSupplyResponse,
    1088: QDAGMessage_Payload.getBlockByTransactionIdRequest,
    1089: QDAGMessage_Payload.getBlockByTransactionIdResponse,
    1090: QDAGMessage_Payload.getUsableAddressesRequest,
    1091: QDAGMessage_Payload.getUsableAddressesResponse,
    1092: QDAGMessage_Payload.getPaginatedUtxosByAddressesRequest,
    1093: QDAGMessage_Payload.getPaginatedUtxosByAddressesResponse,
    1094: QDAGMessage_Payload.getTransactionStatusRequest,
    1095: QDAGMessage_Payload.getTransactionStatusResponse,
    1100: QDAGMessage_Payload.submitTransactionReplacementRequest,
    1101: QDAGMessage_Payload.submitTransactionReplacementResponse,
    1106: QDAGMessage_Payload.getFeeEstimateRequest,
    1107: QDAGMessage_Payload.getFeeEstimateResponse,
    1108: QDAGMessage_Payload.getWalletUtxosRequest,
    1109: QDAGMessage_Payload.getWalletUtxosResponse,
    1110: QDAGMessage_Payload.getChainUpdatesRequest,
    1111: QDAGMessage_Payload.getChainUpdatesResponse,
    1112: QDAGMessage_Payload.getPruningPointUtxosRequest,
    1113: QDAGMessage_Payload.getPruningPointUtxosResponse,
    1114: QDAGMessage_Payload.getBlockRewardRequest,
    1115: QDAGMessage_Payload.getBlockRewardResponse,
    1116: QDAGMessage_Payload.getLatestBlocksRequest,
    1117: QDAGMessage_Payload.getLatestBlocksResponse,
    1118: QDAGMessage_Payload.getBlocksByBlueScoreRequest,
    1119: QDAGMessage_Payload.getBlocksByBlueScoreResponse,
    1120: QDAGMessage_Payload.getTransactionsRequest,
    1121: QDAGMessage_Payload.getTransactionsResponse,
    1122: QDAGMessage_Payload.getAddressBalancesRequest,
    1123: QDAGMessage_Payload.getAddressBalancesResponse,
    1124: QDAGMessage_Payload.notifyDagInfoChangedRequest,
    1125: QDAGMessage_Payload.notifyDagInfoChangedResponse,
    1126: QDAGMessage_Payload.dagInfoChangedNotification,
    0: QDAGMessage_Payload.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QDAGMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..oo(0, [
      1,
      2,
      3,
      5,
      6,
      10,
      12,
      13,
      14,
      15,
      16,
      17,
      19,
      20,
      21,
      22,
      25,
      26,
      27,
      30,
      31,
      33,
      34,
      35,
      36,
      37,
      40,
      41,
      42,
      43,
      44,
      45,
      46,
      47,
      48,
      49,
      50,
      51,
      52,
      53,
      54,
      55,
      56,
      1001,
      1002,
      1003,
      1004,
      1005,
      1006,
      1007,
      1008,
      1009,
      1010,
      1011,
      1012,
      1013,
      1014,
      1015,
      1016,
      1017,
      1018,
      1019,
      1020,
      1021,
      1022,
      1023,
      1024,
      1025,
      1026,
      1027,
      1028,
      1029,
      1030,
      1031,
      1032,
      1033,
      1034,
      1035,
      1036,
      1037,
      1038,
      1039,
      1040,
      1041,
      1042,
      1043,
      1044,
      1045,
      1046,
      1047,
      1048,
      1049,
      1050,
      1051,
      1052,
      1053,
      1054,
      1055,
      1056,
      1057,
      1058,
      1059,
      1060,
      1061,
      1062,
      1063,
      1064,
      1065,
      1066,
      1067,
      1068,
      1069,
      1070,
      1071,
      1072,
      1073,
      1074,
      1075,
      1076,
      1077,
      1078,
      1079,
      1080,
      1081,
      1082,
      1083,
      1084,
      1085,
      1086,
      1087,
      1088,
      1089,
      1090,
      1091,
      1092,
      1093,
      1094,
      1095,
      1100,
      1101,
      1106,
      1107,
      1108,
      1109,
      1110,
      1111,
      1112,
      1113,
      1114,
      1115,
      1116,
      1117,
      1118,
      1119,
      1120,
      1121,
      1122,
      1123,
      1124,
      1125,
      1126
    ])
    ..aOM<$1.AddressesMessage>(1, _omitFieldNames ? '' : 'addresses',
        subBuilder: $1.AddressesMessage.create)
    ..aOM<$1.BlockMessage>(2, _omitFieldNames ? '' : 'block',
        subBuilder: $1.BlockMessage.create)
    ..aOM<$1.TransactionMessage>(3, _omitFieldNames ? '' : 'transaction',
        subBuilder: $1.TransactionMessage.create)
    ..aOM<$1.BlockLocatorMessage>(5, _omitFieldNames ? '' : 'blockLocator',
        protoName: 'blockLocator', subBuilder: $1.BlockLocatorMessage.create)
    ..aOM<$1.RequestAddressesMessage>(
        6, _omitFieldNames ? '' : 'requestAddresses',
        protoName: 'requestAddresses',
        subBuilder: $1.RequestAddressesMessage.create)
    ..aOM<$1.RequestRelayBlocksMessage>(
        10, _omitFieldNames ? '' : 'requestRelayBlocks',
        protoName: 'requestRelayBlocks',
        subBuilder: $1.RequestRelayBlocksMessage.create)
    ..aOM<$1.RequestTransactionsMessage>(
        12, _omitFieldNames ? '' : 'requestTransactions',
        protoName: 'requestTransactions',
        subBuilder: $1.RequestTransactionsMessage.create)
    ..aOM<$1.BlockMessage>(13, _omitFieldNames ? '' : 'ibdBlock',
        protoName: 'ibdBlock', subBuilder: $1.BlockMessage.create)
    ..aOM<$1.InvRelayBlockMessage>(14, _omitFieldNames ? '' : 'invRelayBlock',
        protoName: 'invRelayBlock', subBuilder: $1.InvRelayBlockMessage.create)
    ..aOM<$1.InvTransactionsMessage>(
        15, _omitFieldNames ? '' : 'invTransactions',
        protoName: 'invTransactions',
        subBuilder: $1.InvTransactionsMessage.create)
    ..aOM<$1.PingMessage>(16, _omitFieldNames ? '' : 'ping',
        subBuilder: $1.PingMessage.create)
    ..aOM<$1.PongMessage>(17, _omitFieldNames ? '' : 'pong',
        subBuilder: $1.PongMessage.create)
    ..aOM<$1.VerackMessage>(19, _omitFieldNames ? '' : 'verack',
        subBuilder: $1.VerackMessage.create)
    ..aOM<$1.VersionMessage>(20, _omitFieldNames ? '' : 'version',
        subBuilder: $1.VersionMessage.create)
    ..aOM<$1.TransactionNotFoundMessage>(
        21, _omitFieldNames ? '' : 'transactionNotFound',
        protoName: 'transactionNotFound',
        subBuilder: $1.TransactionNotFoundMessage.create)
    ..aOM<$1.RejectMessage>(22, _omitFieldNames ? '' : 'reject',
        subBuilder: $1.RejectMessage.create)
    ..aOM<$1.PruningPointUtxoSetChunkMessage>(
        25, _omitFieldNames ? '' : 'pruningPointUtxoSetChunk',
        protoName: 'pruningPointUtxoSetChunk',
        subBuilder: $1.PruningPointUtxoSetChunkMessage.create)
    ..aOM<$1.RequestIBDBlocksMessage>(
        26, _omitFieldNames ? '' : 'requestIBDBlocks',
        protoName: 'requestIBDBlocks',
        subBuilder: $1.RequestIBDBlocksMessage.create)
    ..aOM<$1.UnexpectedPruningPointMessage>(
        27, _omitFieldNames ? '' : 'unexpectedPruningPoint',
        protoName: 'unexpectedPruningPoint',
        subBuilder: $1.UnexpectedPruningPointMessage.create)
    ..aOM<$1.IbdBlockLocatorMessage>(
        30, _omitFieldNames ? '' : 'ibdBlockLocator',
        protoName: 'ibdBlockLocator',
        subBuilder: $1.IbdBlockLocatorMessage.create)
    ..aOM<$1.IbdBlockLocatorHighestHashMessage>(
        31, _omitFieldNames ? '' : 'ibdBlockLocatorHighestHash',
        protoName: 'ibdBlockLocatorHighestHash',
        subBuilder: $1.IbdBlockLocatorHighestHashMessage.create)
    ..aOM<$1.RequestNextPruningPointUtxoSetChunkMessage>(
        33, _omitFieldNames ? '' : 'requestNextPruningPointUtxoSetChunk',
        protoName: 'requestNextPruningPointUtxoSetChunk',
        subBuilder: $1.RequestNextPruningPointUtxoSetChunkMessage.create)
    ..aOM<$1.DonePruningPointUtxoSetChunksMessage>(
        34, _omitFieldNames ? '' : 'donePruningPointUtxoSetChunks',
        protoName: 'donePruningPointUtxoSetChunks',
        subBuilder: $1.DonePruningPointUtxoSetChunksMessage.create)
    ..aOM<$1.IbdBlockLocatorHighestHashNotFoundMessage>(
        35, _omitFieldNames ? '' : 'ibdBlockLocatorHighestHashNotFound',
        protoName: 'ibdBlockLocatorHighestHashNotFound',
        subBuilder: $1.IbdBlockLocatorHighestHashNotFoundMessage.create)
    ..aOM<$1.BlockWithTrustedDataMessage>(
        36, _omitFieldNames ? '' : 'blockWithTrustedData',
        protoName: 'blockWithTrustedData',
        subBuilder: $1.BlockWithTrustedDataMessage.create)
    ..aOM<$1.DoneBlocksWithTrustedDataMessage>(
        37, _omitFieldNames ? '' : 'doneBlocksWithTrustedData',
        protoName: 'doneBlocksWithTrustedData',
        subBuilder: $1.DoneBlocksWithTrustedDataMessage.create)
    ..aOM<$1.RequestPruningPointAndItsAnticoneMessage>(
        40, _omitFieldNames ? '' : 'requestPruningPointAndItsAnticone',
        protoName: 'requestPruningPointAndItsAnticone',
        subBuilder: $1.RequestPruningPointAndItsAnticoneMessage.create)
    ..aOM<$1.BlockHeadersMessage>(41, _omitFieldNames ? '' : 'blockHeaders',
        protoName: 'blockHeaders', subBuilder: $1.BlockHeadersMessage.create)
    ..aOM<$1.RequestNextHeadersMessage>(
        42, _omitFieldNames ? '' : 'requestNextHeaders',
        protoName: 'requestNextHeaders',
        subBuilder: $1.RequestNextHeadersMessage.create)
    ..aOM<$1.DoneHeadersMessage>(43, _omitFieldNames ? '' : 'DoneHeaders',
        protoName: 'DoneHeaders', subBuilder: $1.DoneHeadersMessage.create)
    ..aOM<$1.RequestPruningPointUTXOSetMessage>(
        44, _omitFieldNames ? '' : 'requestPruningPointUTXOSet',
        protoName: 'requestPruningPointUTXOSet',
        subBuilder: $1.RequestPruningPointUTXOSetMessage.create)
    ..aOM<$1.RequestHeadersMessage>(45, _omitFieldNames ? '' : 'requestHeaders',
        protoName: 'requestHeaders',
        subBuilder: $1.RequestHeadersMessage.create)
    ..aOM<$1.RequestBlockLocatorMessage>(
        46, _omitFieldNames ? '' : 'requestBlockLocator',
        protoName: 'requestBlockLocator',
        subBuilder: $1.RequestBlockLocatorMessage.create)
    ..aOM<$1.PruningPointsMessage>(47, _omitFieldNames ? '' : 'pruningPoints',
        protoName: 'pruningPoints', subBuilder: $1.PruningPointsMessage.create)
    ..aOM<$1.RequestPruningPointProofMessage>(
        48, _omitFieldNames ? '' : 'requestPruningPointProof',
        protoName: 'requestPruningPointProof',
        subBuilder: $1.RequestPruningPointProofMessage.create)
    ..aOM<$1.PruningPointProofMessage>(
        49, _omitFieldNames ? '' : 'pruningPointProof',
        protoName: 'pruningPointProof',
        subBuilder: $1.PruningPointProofMessage.create)
    ..aOM<$1.ReadyMessage>(50, _omitFieldNames ? '' : 'ready',
        subBuilder: $1.ReadyMessage.create)
    ..aOM<$1.BlockWithTrustedDataV4Message>(
        51, _omitFieldNames ? '' : 'blockWithTrustedDataV4',
        protoName: 'blockWithTrustedDataV4',
        subBuilder: $1.BlockWithTrustedDataV4Message.create)
    ..aOM<$1.TrustedDataMessage>(52, _omitFieldNames ? '' : 'trustedData',
        protoName: 'trustedData', subBuilder: $1.TrustedDataMessage.create)
    ..aOM<$1.RequestIBDChainBlockLocatorMessage>(
        53, _omitFieldNames ? '' : 'requestIBDChainBlockLocator',
        protoName: 'requestIBDChainBlockLocator',
        subBuilder: $1.RequestIBDChainBlockLocatorMessage.create)
    ..aOM<$1.IbdChainBlockLocatorMessage>(
        54, _omitFieldNames ? '' : 'ibdChainBlockLocator',
        protoName: 'ibdChainBlockLocator',
        subBuilder: $1.IbdChainBlockLocatorMessage.create)
    ..aOM<$1.RequestAnticoneMessage>(
        55, _omitFieldNames ? '' : 'requestAnticone',
        protoName: 'requestAnticone',
        subBuilder: $1.RequestAnticoneMessage.create)
    ..aOM<$1.RequestNextPruningPointAndItsAnticoneBlocksMessage>(56,
        _omitFieldNames ? '' : 'requestNextPruningPointAndItsAnticoneBlocks',
        protoName: 'requestNextPruningPointAndItsAnticoneBlocks',
        subBuilder:
            $1.RequestNextPruningPointAndItsAnticoneBlocksMessage.create)
    ..aOM<$2.GetCurrentNetworkRequestMessage>(
        1001, _omitFieldNames ? '' : 'getCurrentNetworkRequest',
        protoName: 'getCurrentNetworkRequest',
        subBuilder: $2.GetCurrentNetworkRequestMessage.create)
    ..aOM<$2.GetCurrentNetworkResponseMessage>(
        1002, _omitFieldNames ? '' : 'getCurrentNetworkResponse',
        protoName: 'getCurrentNetworkResponse',
        subBuilder: $2.GetCurrentNetworkResponseMessage.create)
    ..aOM<$2.SubmitBlockRequestMessage>(
        1003, _omitFieldNames ? '' : 'submitBlockRequest',
        protoName: 'submitBlockRequest',
        subBuilder: $2.SubmitBlockRequestMessage.create)
    ..aOM<$2.SubmitBlockResponseMessage>(
        1004, _omitFieldNames ? '' : 'submitBlockResponse',
        protoName: 'submitBlockResponse',
        subBuilder: $2.SubmitBlockResponseMessage.create)
    ..aOM<$2.GetBlockTemplateRequestMessage>(
        1005, _omitFieldNames ? '' : 'getBlockTemplateRequest',
        protoName: 'getBlockTemplateRequest',
        subBuilder: $2.GetBlockTemplateRequestMessage.create)
    ..aOM<$2.GetBlockTemplateResponseMessage>(
        1006, _omitFieldNames ? '' : 'getBlockTemplateResponse',
        protoName: 'getBlockTemplateResponse',
        subBuilder: $2.GetBlockTemplateResponseMessage.create)
    ..aOM<$2.NotifyBlockAddedRequestMessage>(
        1007, _omitFieldNames ? '' : 'notifyBlockAddedRequest',
        protoName: 'notifyBlockAddedRequest',
        subBuilder: $2.NotifyBlockAddedRequestMessage.create)
    ..aOM<$2.NotifyBlockAddedResponseMessage>(
        1008, _omitFieldNames ? '' : 'notifyBlockAddedResponse',
        protoName: 'notifyBlockAddedResponse',
        subBuilder: $2.NotifyBlockAddedResponseMessage.create)
    ..aOM<$2.BlockAddedNotificationMessage>(
        1009, _omitFieldNames ? '' : 'blockAddedNotification',
        protoName: 'blockAddedNotification',
        subBuilder: $2.BlockAddedNotificationMessage.create)
    ..aOM<$2.GetPeerAddressesRequestMessage>(
        1010, _omitFieldNames ? '' : 'getPeerAddressesRequest',
        protoName: 'getPeerAddressesRequest',
        subBuilder: $2.GetPeerAddressesRequestMessage.create)
    ..aOM<$2.GetPeerAddressesResponseMessage>(
        1011, _omitFieldNames ? '' : 'getPeerAddressesResponse',
        protoName: 'getPeerAddressesResponse',
        subBuilder: $2.GetPeerAddressesResponseMessage.create)
    ..aOM<$2.GetSelectedTipHashRequestMessage>(
        1012, _omitFieldNames ? '' : 'getSelectedTipHashRequest',
        protoName: 'getSelectedTipHashRequest',
        subBuilder: $2.GetSelectedTipHashRequestMessage.create)
    ..aOM<$2.GetSelectedTipHashResponseMessage>(
        1013, _omitFieldNames ? '' : 'getSelectedTipHashResponse',
        protoName: 'getSelectedTipHashResponse',
        subBuilder: $2.GetSelectedTipHashResponseMessage.create)
    ..aOM<$2.GetMempoolEntryRequestMessage>(
        1014, _omitFieldNames ? '' : 'getMempoolEntryRequest',
        protoName: 'getMempoolEntryRequest',
        subBuilder: $2.GetMempoolEntryRequestMessage.create)
    ..aOM<$2.GetMempoolEntryResponseMessage>(
        1015, _omitFieldNames ? '' : 'getMempoolEntryResponse',
        protoName: 'getMempoolEntryResponse',
        subBuilder: $2.GetMempoolEntryResponseMessage.create)
    ..aOM<$2.GetConnectedPeerInfoRequestMessage>(
        1016, _omitFieldNames ? '' : 'getConnectedPeerInfoRequest',
        protoName: 'getConnectedPeerInfoRequest',
        subBuilder: $2.GetConnectedPeerInfoRequestMessage.create)
    ..aOM<$2.GetConnectedPeerInfoResponseMessage>(
        1017, _omitFieldNames ? '' : 'getConnectedPeerInfoResponse',
        protoName: 'getConnectedPeerInfoResponse',
        subBuilder: $2.GetConnectedPeerInfoResponseMessage.create)
    ..aOM<$2.AddPeerRequestMessage>(
        1018, _omitFieldNames ? '' : 'addPeerRequest',
        protoName: 'addPeerRequest',
        subBuilder: $2.AddPeerRequestMessage.create)
    ..aOM<$2.AddPeerResponseMessage>(
        1019, _omitFieldNames ? '' : 'addPeerResponse',
        protoName: 'addPeerResponse',
        subBuilder: $2.AddPeerResponseMessage.create)
    ..aOM<$2.SubmitTransactionRequestMessage>(
        1020, _omitFieldNames ? '' : 'submitTransactionRequest',
        protoName: 'submitTransactionRequest',
        subBuilder: $2.SubmitTransactionRequestMessage.create)
    ..aOM<$2.SubmitTransactionResponseMessage>(
        1021, _omitFieldNames ? '' : 'submitTransactionResponse',
        protoName: 'submitTransactionResponse',
        subBuilder: $2.SubmitTransactionResponseMessage.create)
    ..aOM<$2.NotifyVirtualSelectedParentChainChangedRequestMessage>(1022,
        _omitFieldNames ? '' : 'notifyVirtualSelectedParentChainChangedRequest',
        protoName: 'notifyVirtualSelectedParentChainChangedRequest',
        subBuilder:
            $2.NotifyVirtualSelectedParentChainChangedRequestMessage.create)
    ..aOM<$2.NotifyVirtualSelectedParentChainChangedResponseMessage>(
        1023,
        _omitFieldNames
            ? ''
            : 'notifyVirtualSelectedParentChainChangedResponse',
        protoName: 'notifyVirtualSelectedParentChainChangedResponse',
        subBuilder:
            $2.NotifyVirtualSelectedParentChainChangedResponseMessage.create)
    ..aOM<$2.VirtualSelectedParentChainChangedNotificationMessage>(1024,
        _omitFieldNames ? '' : 'virtualSelectedParentChainChangedNotification',
        protoName: 'virtualSelectedParentChainChangedNotification',
        subBuilder:
            $2.VirtualSelectedParentChainChangedNotificationMessage.create)
    ..aOM<$2.GetBlockRequestMessage>(
        1025, _omitFieldNames ? '' : 'getBlockRequest',
        protoName: 'getBlockRequest',
        subBuilder: $2.GetBlockRequestMessage.create)
    ..aOM<$2.GetBlockResponseMessage>(
        1026, _omitFieldNames ? '' : 'getBlockResponse',
        protoName: 'getBlockResponse',
        subBuilder: $2.GetBlockResponseMessage.create)
    ..aOM<$2.GetSubnetworkRequestMessage>(
        1027, _omitFieldNames ? '' : 'getSubnetworkRequest',
        protoName: 'getSubnetworkRequest',
        subBuilder: $2.GetSubnetworkRequestMessage.create)
    ..aOM<$2.GetSubnetworkResponseMessage>(
        1028, _omitFieldNames ? '' : 'getSubnetworkResponse',
        protoName: 'getSubnetworkResponse',
        subBuilder: $2.GetSubnetworkResponseMessage.create)
    ..aOM<$2.GetVirtualSelectedParentChainFromBlockRequestMessage>(1029,
        _omitFieldNames ? '' : 'getVirtualSelectedParentChainFromBlockRequest',
        protoName: 'getVirtualSelectedParentChainFromBlockRequest',
        subBuilder:
            $2.GetVirtualSelectedParentChainFromBlockRequestMessage.create)
    ..aOM<$2.GetVirtualSelectedParentChainFromBlockResponseMessage>(1030,
        _omitFieldNames ? '' : 'getVirtualSelectedParentChainFromBlockResponse',
        protoName: 'getVirtualSelectedParentChainFromBlockResponse',
        subBuilder:
            $2.GetVirtualSelectedParentChainFromBlockResponseMessage.create)
    ..aOM<$2.GetBlocksRequestMessage>(
        1031, _omitFieldNames ? '' : 'getBlocksRequest',
        protoName: 'getBlocksRequest',
        subBuilder: $2.GetBlocksRequestMessage.create)
    ..aOM<$2.GetBlocksResponseMessage>(
        1032, _omitFieldNames ? '' : 'getBlocksResponse',
        protoName: 'getBlocksResponse',
        subBuilder: $2.GetBlocksResponseMessage.create)
    ..aOM<$2.GetBlockCountRequestMessage>(
        1033, _omitFieldNames ? '' : 'getBlockCountRequest',
        protoName: 'getBlockCountRequest',
        subBuilder: $2.GetBlockCountRequestMessage.create)
    ..aOM<$2.GetBlockCountResponseMessage>(
        1034, _omitFieldNames ? '' : 'getBlockCountResponse',
        protoName: 'getBlockCountResponse',
        subBuilder: $2.GetBlockCountResponseMessage.create)
    ..aOM<$2.GetBlockDagInfoRequestMessage>(
        1035, _omitFieldNames ? '' : 'getBlockDagInfoRequest',
        protoName: 'getBlockDagInfoRequest',
        subBuilder: $2.GetBlockDagInfoRequestMessage.create)
    ..aOM<$2.GetBlockDagInfoResponseMessage>(
        1036, _omitFieldNames ? '' : 'getBlockDagInfoResponse',
        protoName: 'getBlockDagInfoResponse',
        subBuilder: $2.GetBlockDagInfoResponseMessage.create)
    ..aOM<$2.ResolveFinalityConflictRequestMessage>(
        1037, _omitFieldNames ? '' : 'resolveFinalityConflictRequest',
        protoName: 'resolveFinalityConflictRequest',
        subBuilder: $2.ResolveFinalityConflictRequestMessage.create)
    ..aOM<$2.ResolveFinalityConflictResponseMessage>(
        1038, _omitFieldNames ? '' : 'resolveFinalityConflictResponse',
        protoName: 'resolveFinalityConflictResponse',
        subBuilder: $2.ResolveFinalityConflictResponseMessage.create)
    ..aOM<$2.NotifyFinalityConflictsRequestMessage>(
        1039, _omitFieldNames ? '' : 'notifyFinalityConflictsRequest',
        protoName: 'notifyFinalityConflictsRequest',
        subBuilder: $2.NotifyFinalityConflictsRequestMessage.create)
    ..aOM<$2.NotifyFinalityConflictsResponseMessage>(
        1040, _omitFieldNames ? '' : 'notifyFinalityConflictsResponse',
        protoName: 'notifyFinalityConflictsResponse',
        subBuilder: $2.NotifyFinalityConflictsResponseMessage.create)
    ..aOM<$2.FinalityConflictNotificationMessage>(
        1041, _omitFieldNames ? '' : 'finalityConflictNotification',
        protoName: 'finalityConflictNotification',
        subBuilder: $2.FinalityConflictNotificationMessage.create)
    ..aOM<$2.FinalityConflictResolvedNotificationMessage>(
        1042, _omitFieldNames ? '' : 'finalityConflictResolvedNotification',
        protoName: 'finalityConflictResolvedNotification',
        subBuilder: $2.FinalityConflictResolvedNotificationMessage.create)
    ..aOM<$2.GetMempoolEntriesRequestMessage>(
        1043, _omitFieldNames ? '' : 'getMempoolEntriesRequest',
        protoName: 'getMempoolEntriesRequest',
        subBuilder: $2.GetMempoolEntriesRequestMessage.create)
    ..aOM<$2.GetMempoolEntriesResponseMessage>(
        1044, _omitFieldNames ? '' : 'getMempoolEntriesResponse',
        protoName: 'getMempoolEntriesResponse',
        subBuilder: $2.GetMempoolEntriesResponseMessage.create)
    ..aOM<$2.ShutDownRequestMessage>(
        1045, _omitFieldNames ? '' : 'shutDownRequest',
        protoName: 'shutDownRequest',
        subBuilder: $2.ShutDownRequestMessage.create)
    ..aOM<$2.ShutDownResponseMessage>(
        1046, _omitFieldNames ? '' : 'shutDownResponse',
        protoName: 'shutDownResponse',
        subBuilder: $2.ShutDownResponseMessage.create)
    ..aOM<$2.GetHeadersRequestMessage>(
        1047, _omitFieldNames ? '' : 'getHeadersRequest',
        protoName: 'getHeadersRequest',
        subBuilder: $2.GetHeadersRequestMessage.create)
    ..aOM<$2.GetHeadersResponseMessage>(
        1048, _omitFieldNames ? '' : 'getHeadersResponse',
        protoName: 'getHeadersResponse',
        subBuilder: $2.GetHeadersResponseMessage.create)
    ..aOM<$2.NotifyUtxosChangedRequestMessage>(
        1049, _omitFieldNames ? '' : 'notifyUtxosChangedRequest',
        protoName: 'notifyUtxosChangedRequest',
        subBuilder: $2.NotifyUtxosChangedRequestMessage.create)
    ..aOM<$2.NotifyUtxosChangedResponseMessage>(
        1050, _omitFieldNames ? '' : 'notifyUtxosChangedResponse',
        protoName: 'notifyUtxosChangedResponse',
        subBuilder: $2.NotifyUtxosChangedResponseMessage.create)
    ..aOM<$2.UtxosChangedNotificationMessage>(
        1051, _omitFieldNames ? '' : 'utxosChangedNotification',
        protoName: 'utxosChangedNotification',
        subBuilder: $2.UtxosChangedNotificationMessage.create)
    ..aOM<$2.GetUtxosByAddressesRequestMessage>(
        1052, _omitFieldNames ? '' : 'getUtxosByAddressesRequest',
        protoName: 'getUtxosByAddressesRequest',
        subBuilder: $2.GetUtxosByAddressesRequestMessage.create)
    ..aOM<$2.GetUtxosByAddressesResponseMessage>(
        1053, _omitFieldNames ? '' : 'getUtxosByAddressesResponse',
        protoName: 'getUtxosByAddressesResponse',
        subBuilder: $2.GetUtxosByAddressesResponseMessage.create)
    ..aOM<$2.GetVirtualSelectedParentBlueScoreRequestMessage>(
        1054, _omitFieldNames ? '' : 'getVirtualSelectedParentBlueScoreRequest',
        protoName: 'getVirtualSelectedParentBlueScoreRequest',
        subBuilder: $2.GetVirtualSelectedParentBlueScoreRequestMessage.create)
    ..aOM<$2.GetVirtualSelectedParentBlueScoreResponseMessage>(1055,
        _omitFieldNames ? '' : 'getVirtualSelectedParentBlueScoreResponse',
        protoName: 'getVirtualSelectedParentBlueScoreResponse',
        subBuilder: $2.GetVirtualSelectedParentBlueScoreResponseMessage.create)
    ..aOM<$2.NotifyVirtualSelectedParentBlueScoreChangedRequestMessage>(
        1056,
        _omitFieldNames
            ? ''
            : 'notifyVirtualSelectedParentBlueScoreChangedRequest',
        protoName: 'notifyVirtualSelectedParentBlueScoreChangedRequest',
        subBuilder:
            $2.NotifyVirtualSelectedParentBlueScoreChangedRequestMessage.create)
    ..aOM<$2.NotifyVirtualSelectedParentBlueScoreChangedResponseMessage>(
        1057,
        _omitFieldNames
            ? ''
            : 'notifyVirtualSelectedParentBlueScoreChangedResponse',
        protoName: 'notifyVirtualSelectedParentBlueScoreChangedResponse',
        subBuilder: $2
            .NotifyVirtualSelectedParentBlueScoreChangedResponseMessage.create)
    ..aOM<$2.VirtualSelectedParentBlueScoreChangedNotificationMessage>(
        1058,
        _omitFieldNames
            ? ''
            : 'virtualSelectedParentBlueScoreChangedNotification',
        protoName: 'virtualSelectedParentBlueScoreChangedNotification',
        subBuilder:
            $2.VirtualSelectedParentBlueScoreChangedNotificationMessage.create)
    ..aOM<$2.BanRequestMessage>(1059, _omitFieldNames ? '' : 'banRequest',
        protoName: 'banRequest', subBuilder: $2.BanRequestMessage.create)
    ..aOM<$2.BanResponseMessage>(1060, _omitFieldNames ? '' : 'banResponse',
        protoName: 'banResponse', subBuilder: $2.BanResponseMessage.create)
    ..aOM<$2.UnbanRequestMessage>(1061, _omitFieldNames ? '' : 'unbanRequest',
        protoName: 'unbanRequest', subBuilder: $2.UnbanRequestMessage.create)
    ..aOM<$2.UnbanResponseMessage>(1062, _omitFieldNames ? '' : 'unbanResponse',
        protoName: 'unbanResponse', subBuilder: $2.UnbanResponseMessage.create)
    ..aOM<$2.GetInfoRequestMessage>(
        1063, _omitFieldNames ? '' : 'getInfoRequest',
        protoName: 'getInfoRequest',
        subBuilder: $2.GetInfoRequestMessage.create)
    ..aOM<$2.GetInfoResponseMessage>(
        1064, _omitFieldNames ? '' : 'getInfoResponse',
        protoName: 'getInfoResponse',
        subBuilder: $2.GetInfoResponseMessage.create)
    ..aOM<$2.StopNotifyingUtxosChangedRequestMessage>(
        1065, _omitFieldNames ? '' : 'stopNotifyingUtxosChangedRequest',
        protoName: 'stopNotifyingUtxosChangedRequest',
        subBuilder: $2.StopNotifyingUtxosChangedRequestMessage.create)
    ..aOM<$2.StopNotifyingUtxosChangedResponseMessage>(
        1066, _omitFieldNames ? '' : 'stopNotifyingUtxosChangedResponse',
        protoName: 'stopNotifyingUtxosChangedResponse',
        subBuilder: $2.StopNotifyingUtxosChangedResponseMessage.create)
    ..aOM<$2.NotifyPruningPointUTXOSetOverrideRequestMessage>(
        1067, _omitFieldNames ? '' : 'notifyPruningPointUTXOSetOverrideRequest',
        protoName: 'notifyPruningPointUTXOSetOverrideRequest',
        subBuilder: $2.NotifyPruningPointUTXOSetOverrideRequestMessage.create)
    ..aOM<$2.NotifyPruningPointUTXOSetOverrideResponseMessage>(1068,
        _omitFieldNames ? '' : 'notifyPruningPointUTXOSetOverrideResponse',
        protoName: 'notifyPruningPointUTXOSetOverrideResponse',
        subBuilder: $2.NotifyPruningPointUTXOSetOverrideResponseMessage.create)
    ..aOM<$2.PruningPointUTXOSetOverrideNotificationMessage>(
        1069, _omitFieldNames ? '' : 'pruningPointUTXOSetOverrideNotification',
        protoName: 'pruningPointUTXOSetOverrideNotification',
        subBuilder: $2.PruningPointUTXOSetOverrideNotificationMessage.create)
    ..aOM<$2.StopNotifyingPruningPointUTXOSetOverrideRequestMessage>(
        1070,
        _omitFieldNames
            ? ''
            : 'stopNotifyingPruningPointUTXOSetOverrideRequest',
        protoName: 'stopNotifyingPruningPointUTXOSetOverrideRequest',
        subBuilder:
            $2.StopNotifyingPruningPointUTXOSetOverrideRequestMessage.create)
    ..aOM<$2.StopNotifyingPruningPointUTXOSetOverrideResponseMessage>(
        1071,
        _omitFieldNames
            ? ''
            : 'stopNotifyingPruningPointUTXOSetOverrideResponse',
        protoName: 'stopNotifyingPruningPointUTXOSetOverrideResponse',
        subBuilder:
            $2.StopNotifyingPruningPointUTXOSetOverrideResponseMessage.create)
    ..aOM<$2.EstimateNetworkHashesPerSecondRequestMessage>(
        1072, _omitFieldNames ? '' : 'estimateNetworkHashesPerSecondRequest',
        protoName: 'estimateNetworkHashesPerSecondRequest',
        subBuilder: $2.EstimateNetworkHashesPerSecondRequestMessage.create)
    ..aOM<$2.EstimateNetworkHashesPerSecondResponseMessage>(
        1073, _omitFieldNames ? '' : 'estimateNetworkHashesPerSecondResponse',
        protoName: 'estimateNetworkHashesPerSecondResponse',
        subBuilder: $2.EstimateNetworkHashesPerSecondResponseMessage.create)
    ..aOM<$2.NotifyVirtualDaaScoreChangedRequestMessage>(
        1074, _omitFieldNames ? '' : 'notifyVirtualDaaScoreChangedRequest',
        protoName: 'notifyVirtualDaaScoreChangedRequest',
        subBuilder: $2.NotifyVirtualDaaScoreChangedRequestMessage.create)
    ..aOM<$2.NotifyVirtualDaaScoreChangedResponseMessage>(
        1075, _omitFieldNames ? '' : 'notifyVirtualDaaScoreChangedResponse',
        protoName: 'notifyVirtualDaaScoreChangedResponse',
        subBuilder: $2.NotifyVirtualDaaScoreChangedResponseMessage.create)
    ..aOM<$2.VirtualDaaScoreChangedNotificationMessage>(
        1076, _omitFieldNames ? '' : 'virtualDaaScoreChangedNotification',
        protoName: 'virtualDaaScoreChangedNotification',
        subBuilder: $2.VirtualDaaScoreChangedNotificationMessage.create)
    ..aOM<$2.GetBalanceByAddressRequestMessage>(
        1077, _omitFieldNames ? '' : 'getBalanceByAddressRequest',
        protoName: 'getBalanceByAddressRequest',
        subBuilder: $2.GetBalanceByAddressRequestMessage.create)
    ..aOM<$2.GetBalanceByAddressResponseMessage>(
        1078, _omitFieldNames ? '' : 'getBalanceByAddressResponse',
        protoName: 'getBalanceByAddressResponse',
        subBuilder: $2.GetBalanceByAddressResponseMessage.create)
    ..aOM<$2.GetBalancesByAddressesRequestMessage>(
        1079, _omitFieldNames ? '' : 'getBalancesByAddressesRequest',
        protoName: 'getBalancesByAddressesRequest',
        subBuilder: $2.GetBalancesByAddressesRequestMessage.create)
    ..aOM<$2.GetBalancesByAddressesResponseMessage>(
        1080, _omitFieldNames ? '' : 'getBalancesByAddressesResponse',
        protoName: 'getBalancesByAddressesResponse',
        subBuilder: $2.GetBalancesByAddressesResponseMessage.create)
    ..aOM<$2.NotifyNewBlockTemplateRequestMessage>(
        1081, _omitFieldNames ? '' : 'notifyNewBlockTemplateRequest',
        protoName: 'notifyNewBlockTemplateRequest',
        subBuilder: $2.NotifyNewBlockTemplateRequestMessage.create)
    ..aOM<$2.NotifyNewBlockTemplateResponseMessage>(
        1082, _omitFieldNames ? '' : 'notifyNewBlockTemplateResponse',
        protoName: 'notifyNewBlockTemplateResponse',
        subBuilder: $2.NotifyNewBlockTemplateResponseMessage.create)
    ..aOM<$2.NewBlockTemplateNotificationMessage>(
        1083, _omitFieldNames ? '' : 'newBlockTemplateNotification',
        protoName: 'newBlockTemplateNotification',
        subBuilder: $2.NewBlockTemplateNotificationMessage.create)
    ..aOM<$2.GetMempoolEntriesByAddressesRequestMessage>(
        1084, _omitFieldNames ? '' : 'getMempoolEntriesByAddressesRequest',
        protoName: 'getMempoolEntriesByAddressesRequest',
        subBuilder: $2.GetMempoolEntriesByAddressesRequestMessage.create)
    ..aOM<$2.GetMempoolEntriesByAddressesResponseMessage>(
        1085, _omitFieldNames ? '' : 'getMempoolEntriesByAddressesResponse',
        protoName: 'getMempoolEntriesByAddressesResponse',
        subBuilder: $2.GetMempoolEntriesByAddressesResponseMessage.create)
    ..aOM<$2.GetCoinSupplyRequestMessage>(
        1086, _omitFieldNames ? '' : 'getCoinSupplyRequest',
        protoName: 'getCoinSupplyRequest',
        subBuilder: $2.GetCoinSupplyRequestMessage.create)
    ..aOM<$2.GetCoinSupplyResponseMessage>(
        1087, _omitFieldNames ? '' : 'getCoinSupplyResponse',
        protoName: 'getCoinSupplyResponse',
        subBuilder: $2.GetCoinSupplyResponseMessage.create)
    ..aOM<$2.GetBlockByTransactionIDRequestMessage>(
        1088, _omitFieldNames ? '' : 'getBlockByTransactionIdRequest',
        protoName: 'getBlockByTransactionIdRequest',
        subBuilder: $2.GetBlockByTransactionIDRequestMessage.create)
    ..aOM<$2.GetBlockByTransactionIDResponseMessage>(
        1089, _omitFieldNames ? '' : 'getBlockByTransactionIdResponse',
        protoName: 'getBlockByTransactionIdResponse',
        subBuilder: $2.GetBlockByTransactionIDResponseMessage.create)
    ..aOM<$2.GetUsableAddressesRequestMessage>(
        1090, _omitFieldNames ? '' : 'getUsableAddressesRequest',
        protoName: 'getUsableAddressesRequest',
        subBuilder: $2.GetUsableAddressesRequestMessage.create)
    ..aOM<$2.GetUsableAddressesResponseMessage>(
        1091, _omitFieldNames ? '' : 'getUsableAddressesResponse',
        protoName: 'getUsableAddressesResponse',
        subBuilder: $2.GetUsableAddressesResponseMessage.create)
    ..aOM<$2.GetPaginatedUtxosByAddressesRequestMessage>(
        1092, _omitFieldNames ? '' : 'getPaginatedUtxosByAddressesRequest',
        protoName: 'getPaginatedUtxosByAddressesRequest',
        subBuilder: $2.GetPaginatedUtxosByAddressesRequestMessage.create)
    ..aOM<$2.GetPaginatedUtxosByAddressesResponseMessage>(
        1093, _omitFieldNames ? '' : 'getPaginatedUtxosByAddressesResponse',
        protoName: 'getPaginatedUtxosByAddressesResponse',
        subBuilder: $2.GetPaginatedUtxosByAddressesResponseMessage.create)
    ..aOM<$2.GetTransactionStatusRequestMessage>(
        1094, _omitFieldNames ? '' : 'getTransactionStatusRequest',
        protoName: 'getTransactionStatusRequest',
        subBuilder: $2.GetTransactionStatusRequestMessage.create)
    ..aOM<$2.GetTransactionStatusResponseMessage>(
        1095, _omitFieldNames ? '' : 'getTransactionStatusResponse',
        protoName: 'getTransactionStatusResponse',
        subBuilder: $2.GetTransactionStatusResponseMessage.create)
    ..aOM<$2.SubmitTransactionReplacementRequestMessage>(
        1100, _omitFieldNames ? '' : 'submitTransactionReplacementRequest',
        protoName: 'submitTransactionReplacementRequest',
        subBuilder: $2.SubmitTransactionReplacementRequestMessage.create)
    ..aOM<$2.SubmitTransactionReplacementResponseMessage>(
        1101, _omitFieldNames ? '' : 'submitTransactionReplacementResponse',
        protoName: 'submitTransactionReplacementResponse',
        subBuilder: $2.SubmitTransactionReplacementResponseMessage.create)
    ..aOM<$2.GetFeeEstimateRequestMessage>(
        1106, _omitFieldNames ? '' : 'getFeeEstimateRequest',
        protoName: 'getFeeEstimateRequest',
        subBuilder: $2.GetFeeEstimateRequestMessage.create)
    ..aOM<$2.GetFeeEstimateResponseMessage>(
        1107, _omitFieldNames ? '' : 'getFeeEstimateResponse',
        protoName: 'getFeeEstimateResponse',
        subBuilder: $2.GetFeeEstimateResponseMessage.create)
    ..aOM<$2.GetWalletUtxosRequestMessage>(
        1108, _omitFieldNames ? '' : 'getWalletUtxosRequest',
        protoName: 'getWalletUtxosRequest',
        subBuilder: $2.GetWalletUtxosRequestMessage.create)
    ..aOM<$2.GetWalletUtxosResponseMessage>(
        1109, _omitFieldNames ? '' : 'getWalletUtxosResponse',
        protoName: 'getWalletUtxosResponse',
        subBuilder: $2.GetWalletUtxosResponseMessage.create)
    ..aOM<$2.GetChainUpdatesRequestMessage>(
        1110, _omitFieldNames ? '' : 'getChainUpdatesRequest',
        protoName: 'getChainUpdatesRequest',
        subBuilder: $2.GetChainUpdatesRequestMessage.create)
    ..aOM<$2.GetChainUpdatesResponseMessage>(
        1111, _omitFieldNames ? '' : 'getChainUpdatesResponse',
        protoName: 'getChainUpdatesResponse',
        subBuilder: $2.GetChainUpdatesResponseMessage.create)
    ..aOM<$2.GetPruningPointUtxosRequestMessage>(
        1112, _omitFieldNames ? '' : 'getPruningPointUtxosRequest',
        protoName: 'getPruningPointUtxosRequest',
        subBuilder: $2.GetPruningPointUtxosRequestMessage.create)
    ..aOM<$2.GetPruningPointUtxosResponseMessage>(
        1113, _omitFieldNames ? '' : 'getPruningPointUtxosResponse',
        protoName: 'getPruningPointUtxosResponse',
        subBuilder: $2.GetPruningPointUtxosResponseMessage.create)
    ..aOM<$2.GetBlockRewardRequestMessage>(
        1114, _omitFieldNames ? '' : 'getBlockRewardRequest',
        protoName: 'getBlockRewardRequest',
        subBuilder: $2.GetBlockRewardRequestMessage.create)
    ..aOM<$2.GetBlockRewardResponseMessage>(
        1115, _omitFieldNames ? '' : 'getBlockRewardResponse',
        protoName: 'getBlockRewardResponse',
        subBuilder: $2.GetBlockRewardResponseMessage.create)
    ..aOM<$2.GetLatestBlocksRequestMessage>(
        1116, _omitFieldNames ? '' : 'getLatestBlocksRequest',
        protoName: 'getLatestBlocksRequest',
        subBuilder: $2.GetLatestBlocksRequestMessage.create)
    ..aOM<$2.GetLatestBlocksResponseMessage>(
        1117, _omitFieldNames ? '' : 'getLatestBlocksResponse',
        protoName: 'getLatestBlocksResponse',
        subBuilder: $2.GetLatestBlocksResponseMessage.create)
    ..aOM<$2.GetBlocksByBlueScoreRequestMessage>(
        1118, _omitFieldNames ? '' : 'getBlocksByBlueScoreRequest',
        protoName: 'getBlocksByBlueScoreRequest',
        subBuilder: $2.GetBlocksByBlueScoreRequestMessage.create)
    ..aOM<$2.GetBlocksByBlueScoreResponseMessage>(
        1119, _omitFieldNames ? '' : 'getBlocksByBlueScoreResponse',
        protoName: 'getBlocksByBlueScoreResponse',
        subBuilder: $2.GetBlocksByBlueScoreResponseMessage.create)
    ..aOM<$2.GetTransactionsRequestMessage>(
        1120, _omitFieldNames ? '' : 'getTransactionsRequest',
        protoName: 'getTransactionsRequest',
        subBuilder: $2.GetTransactionsRequestMessage.create)
    ..aOM<$2.GetTransactionsResponseMessage>(
        1121, _omitFieldNames ? '' : 'getTransactionsResponse',
        protoName: 'getTransactionsResponse',
        subBuilder: $2.GetTransactionsResponseMessage.create)
    ..aOM<$2.GetAddressBalancesRequestMessage>(
        1122, _omitFieldNames ? '' : 'getAddressBalancesRequest',
        protoName: 'getAddressBalancesRequest',
        subBuilder: $2.GetAddressBalancesRequestMessage.create)
    ..aOM<$2.GetAddressBalancesResponseMessage>(
        1123, _omitFieldNames ? '' : 'getAddressBalancesResponse',
        protoName: 'getAddressBalancesResponse',
        subBuilder: $2.GetAddressBalancesResponseMessage.create)
    ..aOM<$2.NotifyDagInfoChangedRequestMessage>(
        1124, _omitFieldNames ? '' : 'notifyDagInfoChangedRequest',
        protoName: 'notifyDagInfoChangedRequest',
        subBuilder: $2.NotifyDagInfoChangedRequestMessage.create)
    ..aOM<$2.NotifyDagInfoChangedResponseMessage>(
        1125, _omitFieldNames ? '' : 'notifyDagInfoChangedResponse',
        protoName: 'notifyDagInfoChangedResponse',
        subBuilder: $2.NotifyDagInfoChangedResponseMessage.create)
    ..aOM<$2.DagInfoChangedNotificationMessage>(
        1126, _omitFieldNames ? '' : 'dagInfoChangedNotification',
        protoName: 'dagInfoChangedNotification',
        subBuilder: $2.DagInfoChangedNotificationMessage.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QDAGMessage clone() => QDAGMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QDAGMessage copyWith(void Function(QDAGMessage) updates) =>
      super.copyWith((message) => updates(message as QDAGMessage))
          as QDAGMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static QDAGMessage create() => QDAGMessage._();
  @$core.override
  QDAGMessage createEmptyInstance() => create();
  static $pb.PbList<QDAGMessage> createRepeated() => $pb.PbList<QDAGMessage>();
  @$core.pragma('dart2js:noInline')
  static QDAGMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QDAGMessage>(create);
  static QDAGMessage? _defaultInstance;

  QDAGMessage_Payload whichPayload() =>
      _QDAGMessage_PayloadByTag[$_whichOneof(0)]!;
  void clearPayload() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $1.AddressesMessage get addresses => $_getN(0);
  @$pb.TagNumber(1)
  set addresses($1.AddressesMessage value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAddresses() => $_has(0);
  @$pb.TagNumber(1)
  void clearAddresses() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.AddressesMessage ensureAddresses() => $_ensure(0);

  @$pb.TagNumber(2)
  $1.BlockMessage get block => $_getN(1);
  @$pb.TagNumber(2)
  set block($1.BlockMessage value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasBlock() => $_has(1);
  @$pb.TagNumber(2)
  void clearBlock() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.BlockMessage ensureBlock() => $_ensure(1);

  @$pb.TagNumber(3)
  $1.TransactionMessage get transaction => $_getN(2);
  @$pb.TagNumber(3)
  set transaction($1.TransactionMessage value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTransaction() => $_has(2);
  @$pb.TagNumber(3)
  void clearTransaction() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.TransactionMessage ensureTransaction() => $_ensure(2);

  @$pb.TagNumber(5)
  $1.BlockLocatorMessage get blockLocator => $_getN(3);
  @$pb.TagNumber(5)
  set blockLocator($1.BlockLocatorMessage value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasBlockLocator() => $_has(3);
  @$pb.TagNumber(5)
  void clearBlockLocator() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.BlockLocatorMessage ensureBlockLocator() => $_ensure(3);

  @$pb.TagNumber(6)
  $1.RequestAddressesMessage get requestAddresses => $_getN(4);
  @$pb.TagNumber(6)
  set requestAddresses($1.RequestAddressesMessage value) =>
      $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasRequestAddresses() => $_has(4);
  @$pb.TagNumber(6)
  void clearRequestAddresses() => $_clearField(6);
  @$pb.TagNumber(6)
  $1.RequestAddressesMessage ensureRequestAddresses() => $_ensure(4);

  @$pb.TagNumber(10)
  $1.RequestRelayBlocksMessage get requestRelayBlocks => $_getN(5);
  @$pb.TagNumber(10)
  set requestRelayBlocks($1.RequestRelayBlocksMessage value) =>
      $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasRequestRelayBlocks() => $_has(5);
  @$pb.TagNumber(10)
  void clearRequestRelayBlocks() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.RequestRelayBlocksMessage ensureRequestRelayBlocks() => $_ensure(5);

  @$pb.TagNumber(12)
  $1.RequestTransactionsMessage get requestTransactions => $_getN(6);
  @$pb.TagNumber(12)
  set requestTransactions($1.RequestTransactionsMessage value) =>
      $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasRequestTransactions() => $_has(6);
  @$pb.TagNumber(12)
  void clearRequestTransactions() => $_clearField(12);
  @$pb.TagNumber(12)
  $1.RequestTransactionsMessage ensureRequestTransactions() => $_ensure(6);

  @$pb.TagNumber(13)
  $1.BlockMessage get ibdBlock => $_getN(7);
  @$pb.TagNumber(13)
  set ibdBlock($1.BlockMessage value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasIbdBlock() => $_has(7);
  @$pb.TagNumber(13)
  void clearIbdBlock() => $_clearField(13);
  @$pb.TagNumber(13)
  $1.BlockMessage ensureIbdBlock() => $_ensure(7);

  @$pb.TagNumber(14)
  $1.InvRelayBlockMessage get invRelayBlock => $_getN(8);
  @$pb.TagNumber(14)
  set invRelayBlock($1.InvRelayBlockMessage value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasInvRelayBlock() => $_has(8);
  @$pb.TagNumber(14)
  void clearInvRelayBlock() => $_clearField(14);
  @$pb.TagNumber(14)
  $1.InvRelayBlockMessage ensureInvRelayBlock() => $_ensure(8);

  @$pb.TagNumber(15)
  $1.InvTransactionsMessage get invTransactions => $_getN(9);
  @$pb.TagNumber(15)
  set invTransactions($1.InvTransactionsMessage value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasInvTransactions() => $_has(9);
  @$pb.TagNumber(15)
  void clearInvTransactions() => $_clearField(15);
  @$pb.TagNumber(15)
  $1.InvTransactionsMessage ensureInvTransactions() => $_ensure(9);

  @$pb.TagNumber(16)
  $1.PingMessage get ping => $_getN(10);
  @$pb.TagNumber(16)
  set ping($1.PingMessage value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasPing() => $_has(10);
  @$pb.TagNumber(16)
  void clearPing() => $_clearField(16);
  @$pb.TagNumber(16)
  $1.PingMessage ensurePing() => $_ensure(10);

  @$pb.TagNumber(17)
  $1.PongMessage get pong => $_getN(11);
  @$pb.TagNumber(17)
  set pong($1.PongMessage value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasPong() => $_has(11);
  @$pb.TagNumber(17)
  void clearPong() => $_clearField(17);
  @$pb.TagNumber(17)
  $1.PongMessage ensurePong() => $_ensure(11);

  @$pb.TagNumber(19)
  $1.VerackMessage get verack => $_getN(12);
  @$pb.TagNumber(19)
  set verack($1.VerackMessage value) => $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasVerack() => $_has(12);
  @$pb.TagNumber(19)
  void clearVerack() => $_clearField(19);
  @$pb.TagNumber(19)
  $1.VerackMessage ensureVerack() => $_ensure(12);

  @$pb.TagNumber(20)
  $1.VersionMessage get version => $_getN(13);
  @$pb.TagNumber(20)
  set version($1.VersionMessage value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasVersion() => $_has(13);
  @$pb.TagNumber(20)
  void clearVersion() => $_clearField(20);
  @$pb.TagNumber(20)
  $1.VersionMessage ensureVersion() => $_ensure(13);

  @$pb.TagNumber(21)
  $1.TransactionNotFoundMessage get transactionNotFound => $_getN(14);
  @$pb.TagNumber(21)
  set transactionNotFound($1.TransactionNotFoundMessage value) =>
      $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasTransactionNotFound() => $_has(14);
  @$pb.TagNumber(21)
  void clearTransactionNotFound() => $_clearField(21);
  @$pb.TagNumber(21)
  $1.TransactionNotFoundMessage ensureTransactionNotFound() => $_ensure(14);

  @$pb.TagNumber(22)
  $1.RejectMessage get reject => $_getN(15);
  @$pb.TagNumber(22)
  set reject($1.RejectMessage value) => $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasReject() => $_has(15);
  @$pb.TagNumber(22)
  void clearReject() => $_clearField(22);
  @$pb.TagNumber(22)
  $1.RejectMessage ensureReject() => $_ensure(15);

  @$pb.TagNumber(25)
  $1.PruningPointUtxoSetChunkMessage get pruningPointUtxoSetChunk => $_getN(16);
  @$pb.TagNumber(25)
  set pruningPointUtxoSetChunk($1.PruningPointUtxoSetChunkMessage value) =>
      $_setField(25, value);
  @$pb.TagNumber(25)
  $core.bool hasPruningPointUtxoSetChunk() => $_has(16);
  @$pb.TagNumber(25)
  void clearPruningPointUtxoSetChunk() => $_clearField(25);
  @$pb.TagNumber(25)
  $1.PruningPointUtxoSetChunkMessage ensurePruningPointUtxoSetChunk() =>
      $_ensure(16);

  @$pb.TagNumber(26)
  $1.RequestIBDBlocksMessage get requestIBDBlocks => $_getN(17);
  @$pb.TagNumber(26)
  set requestIBDBlocks($1.RequestIBDBlocksMessage value) =>
      $_setField(26, value);
  @$pb.TagNumber(26)
  $core.bool hasRequestIBDBlocks() => $_has(17);
  @$pb.TagNumber(26)
  void clearRequestIBDBlocks() => $_clearField(26);
  @$pb.TagNumber(26)
  $1.RequestIBDBlocksMessage ensureRequestIBDBlocks() => $_ensure(17);

  @$pb.TagNumber(27)
  $1.UnexpectedPruningPointMessage get unexpectedPruningPoint => $_getN(18);
  @$pb.TagNumber(27)
  set unexpectedPruningPoint($1.UnexpectedPruningPointMessage value) =>
      $_setField(27, value);
  @$pb.TagNumber(27)
  $core.bool hasUnexpectedPruningPoint() => $_has(18);
  @$pb.TagNumber(27)
  void clearUnexpectedPruningPoint() => $_clearField(27);
  @$pb.TagNumber(27)
  $1.UnexpectedPruningPointMessage ensureUnexpectedPruningPoint() =>
      $_ensure(18);

  @$pb.TagNumber(30)
  $1.IbdBlockLocatorMessage get ibdBlockLocator => $_getN(19);
  @$pb.TagNumber(30)
  set ibdBlockLocator($1.IbdBlockLocatorMessage value) => $_setField(30, value);
  @$pb.TagNumber(30)
  $core.bool hasIbdBlockLocator() => $_has(19);
  @$pb.TagNumber(30)
  void clearIbdBlockLocator() => $_clearField(30);
  @$pb.TagNumber(30)
  $1.IbdBlockLocatorMessage ensureIbdBlockLocator() => $_ensure(19);

  @$pb.TagNumber(31)
  $1.IbdBlockLocatorHighestHashMessage get ibdBlockLocatorHighestHash =>
      $_getN(20);
  @$pb.TagNumber(31)
  set ibdBlockLocatorHighestHash($1.IbdBlockLocatorHighestHashMessage value) =>
      $_setField(31, value);
  @$pb.TagNumber(31)
  $core.bool hasIbdBlockLocatorHighestHash() => $_has(20);
  @$pb.TagNumber(31)
  void clearIbdBlockLocatorHighestHash() => $_clearField(31);
  @$pb.TagNumber(31)
  $1.IbdBlockLocatorHighestHashMessage ensureIbdBlockLocatorHighestHash() =>
      $_ensure(20);

  @$pb.TagNumber(33)
  $1.RequestNextPruningPointUtxoSetChunkMessage
      get requestNextPruningPointUtxoSetChunk => $_getN(21);
  @$pb.TagNumber(33)
  set requestNextPruningPointUtxoSetChunk(
          $1.RequestNextPruningPointUtxoSetChunkMessage value) =>
      $_setField(33, value);
  @$pb.TagNumber(33)
  $core.bool hasRequestNextPruningPointUtxoSetChunk() => $_has(21);
  @$pb.TagNumber(33)
  void clearRequestNextPruningPointUtxoSetChunk() => $_clearField(33);
  @$pb.TagNumber(33)
  $1.RequestNextPruningPointUtxoSetChunkMessage
      ensureRequestNextPruningPointUtxoSetChunk() => $_ensure(21);

  @$pb.TagNumber(34)
  $1.DonePruningPointUtxoSetChunksMessage get donePruningPointUtxoSetChunks =>
      $_getN(22);
  @$pb.TagNumber(34)
  set donePruningPointUtxoSetChunks(
          $1.DonePruningPointUtxoSetChunksMessage value) =>
      $_setField(34, value);
  @$pb.TagNumber(34)
  $core.bool hasDonePruningPointUtxoSetChunks() => $_has(22);
  @$pb.TagNumber(34)
  void clearDonePruningPointUtxoSetChunks() => $_clearField(34);
  @$pb.TagNumber(34)
  $1.DonePruningPointUtxoSetChunksMessage
      ensureDonePruningPointUtxoSetChunks() => $_ensure(22);

  @$pb.TagNumber(35)
  $1.IbdBlockLocatorHighestHashNotFoundMessage
      get ibdBlockLocatorHighestHashNotFound => $_getN(23);
  @$pb.TagNumber(35)
  set ibdBlockLocatorHighestHashNotFound(
          $1.IbdBlockLocatorHighestHashNotFoundMessage value) =>
      $_setField(35, value);
  @$pb.TagNumber(35)
  $core.bool hasIbdBlockLocatorHighestHashNotFound() => $_has(23);
  @$pb.TagNumber(35)
  void clearIbdBlockLocatorHighestHashNotFound() => $_clearField(35);
  @$pb.TagNumber(35)
  $1.IbdBlockLocatorHighestHashNotFoundMessage
      ensureIbdBlockLocatorHighestHashNotFound() => $_ensure(23);

  @$pb.TagNumber(36)
  $1.BlockWithTrustedDataMessage get blockWithTrustedData => $_getN(24);
  @$pb.TagNumber(36)
  set blockWithTrustedData($1.BlockWithTrustedDataMessage value) =>
      $_setField(36, value);
  @$pb.TagNumber(36)
  $core.bool hasBlockWithTrustedData() => $_has(24);
  @$pb.TagNumber(36)
  void clearBlockWithTrustedData() => $_clearField(36);
  @$pb.TagNumber(36)
  $1.BlockWithTrustedDataMessage ensureBlockWithTrustedData() => $_ensure(24);

  @$pb.TagNumber(37)
  $1.DoneBlocksWithTrustedDataMessage get doneBlocksWithTrustedData =>
      $_getN(25);
  @$pb.TagNumber(37)
  set doneBlocksWithTrustedData($1.DoneBlocksWithTrustedDataMessage value) =>
      $_setField(37, value);
  @$pb.TagNumber(37)
  $core.bool hasDoneBlocksWithTrustedData() => $_has(25);
  @$pb.TagNumber(37)
  void clearDoneBlocksWithTrustedData() => $_clearField(37);
  @$pb.TagNumber(37)
  $1.DoneBlocksWithTrustedDataMessage ensureDoneBlocksWithTrustedData() =>
      $_ensure(25);

  @$pb.TagNumber(40)
  $1.RequestPruningPointAndItsAnticoneMessage
      get requestPruningPointAndItsAnticone => $_getN(26);
  @$pb.TagNumber(40)
  set requestPruningPointAndItsAnticone(
          $1.RequestPruningPointAndItsAnticoneMessage value) =>
      $_setField(40, value);
  @$pb.TagNumber(40)
  $core.bool hasRequestPruningPointAndItsAnticone() => $_has(26);
  @$pb.TagNumber(40)
  void clearRequestPruningPointAndItsAnticone() => $_clearField(40);
  @$pb.TagNumber(40)
  $1.RequestPruningPointAndItsAnticoneMessage
      ensureRequestPruningPointAndItsAnticone() => $_ensure(26);

  @$pb.TagNumber(41)
  $1.BlockHeadersMessage get blockHeaders => $_getN(27);
  @$pb.TagNumber(41)
  set blockHeaders($1.BlockHeadersMessage value) => $_setField(41, value);
  @$pb.TagNumber(41)
  $core.bool hasBlockHeaders() => $_has(27);
  @$pb.TagNumber(41)
  void clearBlockHeaders() => $_clearField(41);
  @$pb.TagNumber(41)
  $1.BlockHeadersMessage ensureBlockHeaders() => $_ensure(27);

  @$pb.TagNumber(42)
  $1.RequestNextHeadersMessage get requestNextHeaders => $_getN(28);
  @$pb.TagNumber(42)
  set requestNextHeaders($1.RequestNextHeadersMessage value) =>
      $_setField(42, value);
  @$pb.TagNumber(42)
  $core.bool hasRequestNextHeaders() => $_has(28);
  @$pb.TagNumber(42)
  void clearRequestNextHeaders() => $_clearField(42);
  @$pb.TagNumber(42)
  $1.RequestNextHeadersMessage ensureRequestNextHeaders() => $_ensure(28);

  @$pb.TagNumber(43)
  $1.DoneHeadersMessage get doneHeaders => $_getN(29);
  @$pb.TagNumber(43)
  set doneHeaders($1.DoneHeadersMessage value) => $_setField(43, value);
  @$pb.TagNumber(43)
  $core.bool hasDoneHeaders() => $_has(29);
  @$pb.TagNumber(43)
  void clearDoneHeaders() => $_clearField(43);
  @$pb.TagNumber(43)
  $1.DoneHeadersMessage ensureDoneHeaders() => $_ensure(29);

  @$pb.TagNumber(44)
  $1.RequestPruningPointUTXOSetMessage get requestPruningPointUTXOSet =>
      $_getN(30);
  @$pb.TagNumber(44)
  set requestPruningPointUTXOSet($1.RequestPruningPointUTXOSetMessage value) =>
      $_setField(44, value);
  @$pb.TagNumber(44)
  $core.bool hasRequestPruningPointUTXOSet() => $_has(30);
  @$pb.TagNumber(44)
  void clearRequestPruningPointUTXOSet() => $_clearField(44);
  @$pb.TagNumber(44)
  $1.RequestPruningPointUTXOSetMessage ensureRequestPruningPointUTXOSet() =>
      $_ensure(30);

  @$pb.TagNumber(45)
  $1.RequestHeadersMessage get requestHeaders => $_getN(31);
  @$pb.TagNumber(45)
  set requestHeaders($1.RequestHeadersMessage value) => $_setField(45, value);
  @$pb.TagNumber(45)
  $core.bool hasRequestHeaders() => $_has(31);
  @$pb.TagNumber(45)
  void clearRequestHeaders() => $_clearField(45);
  @$pb.TagNumber(45)
  $1.RequestHeadersMessage ensureRequestHeaders() => $_ensure(31);

  @$pb.TagNumber(46)
  $1.RequestBlockLocatorMessage get requestBlockLocator => $_getN(32);
  @$pb.TagNumber(46)
  set requestBlockLocator($1.RequestBlockLocatorMessage value) =>
      $_setField(46, value);
  @$pb.TagNumber(46)
  $core.bool hasRequestBlockLocator() => $_has(32);
  @$pb.TagNumber(46)
  void clearRequestBlockLocator() => $_clearField(46);
  @$pb.TagNumber(46)
  $1.RequestBlockLocatorMessage ensureRequestBlockLocator() => $_ensure(32);

  @$pb.TagNumber(47)
  $1.PruningPointsMessage get pruningPoints => $_getN(33);
  @$pb.TagNumber(47)
  set pruningPoints($1.PruningPointsMessage value) => $_setField(47, value);
  @$pb.TagNumber(47)
  $core.bool hasPruningPoints() => $_has(33);
  @$pb.TagNumber(47)
  void clearPruningPoints() => $_clearField(47);
  @$pb.TagNumber(47)
  $1.PruningPointsMessage ensurePruningPoints() => $_ensure(33);

  @$pb.TagNumber(48)
  $1.RequestPruningPointProofMessage get requestPruningPointProof => $_getN(34);
  @$pb.TagNumber(48)
  set requestPruningPointProof($1.RequestPruningPointProofMessage value) =>
      $_setField(48, value);
  @$pb.TagNumber(48)
  $core.bool hasRequestPruningPointProof() => $_has(34);
  @$pb.TagNumber(48)
  void clearRequestPruningPointProof() => $_clearField(48);
  @$pb.TagNumber(48)
  $1.RequestPruningPointProofMessage ensureRequestPruningPointProof() =>
      $_ensure(34);

  @$pb.TagNumber(49)
  $1.PruningPointProofMessage get pruningPointProof => $_getN(35);
  @$pb.TagNumber(49)
  set pruningPointProof($1.PruningPointProofMessage value) =>
      $_setField(49, value);
  @$pb.TagNumber(49)
  $core.bool hasPruningPointProof() => $_has(35);
  @$pb.TagNumber(49)
  void clearPruningPointProof() => $_clearField(49);
  @$pb.TagNumber(49)
  $1.PruningPointProofMessage ensurePruningPointProof() => $_ensure(35);

  @$pb.TagNumber(50)
  $1.ReadyMessage get ready => $_getN(36);
  @$pb.TagNumber(50)
  set ready($1.ReadyMessage value) => $_setField(50, value);
  @$pb.TagNumber(50)
  $core.bool hasReady() => $_has(36);
  @$pb.TagNumber(50)
  void clearReady() => $_clearField(50);
  @$pb.TagNumber(50)
  $1.ReadyMessage ensureReady() => $_ensure(36);

  @$pb.TagNumber(51)
  $1.BlockWithTrustedDataV4Message get blockWithTrustedDataV4 => $_getN(37);
  @$pb.TagNumber(51)
  set blockWithTrustedDataV4($1.BlockWithTrustedDataV4Message value) =>
      $_setField(51, value);
  @$pb.TagNumber(51)
  $core.bool hasBlockWithTrustedDataV4() => $_has(37);
  @$pb.TagNumber(51)
  void clearBlockWithTrustedDataV4() => $_clearField(51);
  @$pb.TagNumber(51)
  $1.BlockWithTrustedDataV4Message ensureBlockWithTrustedDataV4() =>
      $_ensure(37);

  @$pb.TagNumber(52)
  $1.TrustedDataMessage get trustedData => $_getN(38);
  @$pb.TagNumber(52)
  set trustedData($1.TrustedDataMessage value) => $_setField(52, value);
  @$pb.TagNumber(52)
  $core.bool hasTrustedData() => $_has(38);
  @$pb.TagNumber(52)
  void clearTrustedData() => $_clearField(52);
  @$pb.TagNumber(52)
  $1.TrustedDataMessage ensureTrustedData() => $_ensure(38);

  @$pb.TagNumber(53)
  $1.RequestIBDChainBlockLocatorMessage get requestIBDChainBlockLocator =>
      $_getN(39);
  @$pb.TagNumber(53)
  set requestIBDChainBlockLocator(
          $1.RequestIBDChainBlockLocatorMessage value) =>
      $_setField(53, value);
  @$pb.TagNumber(53)
  $core.bool hasRequestIBDChainBlockLocator() => $_has(39);
  @$pb.TagNumber(53)
  void clearRequestIBDChainBlockLocator() => $_clearField(53);
  @$pb.TagNumber(53)
  $1.RequestIBDChainBlockLocatorMessage ensureRequestIBDChainBlockLocator() =>
      $_ensure(39);

  @$pb.TagNumber(54)
  $1.IbdChainBlockLocatorMessage get ibdChainBlockLocator => $_getN(40);
  @$pb.TagNumber(54)
  set ibdChainBlockLocator($1.IbdChainBlockLocatorMessage value) =>
      $_setField(54, value);
  @$pb.TagNumber(54)
  $core.bool hasIbdChainBlockLocator() => $_has(40);
  @$pb.TagNumber(54)
  void clearIbdChainBlockLocator() => $_clearField(54);
  @$pb.TagNumber(54)
  $1.IbdChainBlockLocatorMessage ensureIbdChainBlockLocator() => $_ensure(40);

  @$pb.TagNumber(55)
  $1.RequestAnticoneMessage get requestAnticone => $_getN(41);
  @$pb.TagNumber(55)
  set requestAnticone($1.RequestAnticoneMessage value) => $_setField(55, value);
  @$pb.TagNumber(55)
  $core.bool hasRequestAnticone() => $_has(41);
  @$pb.TagNumber(55)
  void clearRequestAnticone() => $_clearField(55);
  @$pb.TagNumber(55)
  $1.RequestAnticoneMessage ensureRequestAnticone() => $_ensure(41);

  @$pb.TagNumber(56)
  $1.RequestNextPruningPointAndItsAnticoneBlocksMessage
      get requestNextPruningPointAndItsAnticoneBlocks => $_getN(42);
  @$pb.TagNumber(56)
  set requestNextPruningPointAndItsAnticoneBlocks(
          $1.RequestNextPruningPointAndItsAnticoneBlocksMessage value) =>
      $_setField(56, value);
  @$pb.TagNumber(56)
  $core.bool hasRequestNextPruningPointAndItsAnticoneBlocks() => $_has(42);
  @$pb.TagNumber(56)
  void clearRequestNextPruningPointAndItsAnticoneBlocks() => $_clearField(56);
  @$pb.TagNumber(56)
  $1.RequestNextPruningPointAndItsAnticoneBlocksMessage
      ensureRequestNextPruningPointAndItsAnticoneBlocks() => $_ensure(42);

  @$pb.TagNumber(1001)
  $2.GetCurrentNetworkRequestMessage get getCurrentNetworkRequest => $_getN(43);
  @$pb.TagNumber(1001)
  set getCurrentNetworkRequest($2.GetCurrentNetworkRequestMessage value) =>
      $_setField(1001, value);
  @$pb.TagNumber(1001)
  $core.bool hasGetCurrentNetworkRequest() => $_has(43);
  @$pb.TagNumber(1001)
  void clearGetCurrentNetworkRequest() => $_clearField(1001);
  @$pb.TagNumber(1001)
  $2.GetCurrentNetworkRequestMessage ensureGetCurrentNetworkRequest() =>
      $_ensure(43);

  @$pb.TagNumber(1002)
  $2.GetCurrentNetworkResponseMessage get getCurrentNetworkResponse =>
      $_getN(44);
  @$pb.TagNumber(1002)
  set getCurrentNetworkResponse($2.GetCurrentNetworkResponseMessage value) =>
      $_setField(1002, value);
  @$pb.TagNumber(1002)
  $core.bool hasGetCurrentNetworkResponse() => $_has(44);
  @$pb.TagNumber(1002)
  void clearGetCurrentNetworkResponse() => $_clearField(1002);
  @$pb.TagNumber(1002)
  $2.GetCurrentNetworkResponseMessage ensureGetCurrentNetworkResponse() =>
      $_ensure(44);

  @$pb.TagNumber(1003)
  $2.SubmitBlockRequestMessage get submitBlockRequest => $_getN(45);
  @$pb.TagNumber(1003)
  set submitBlockRequest($2.SubmitBlockRequestMessage value) =>
      $_setField(1003, value);
  @$pb.TagNumber(1003)
  $core.bool hasSubmitBlockRequest() => $_has(45);
  @$pb.TagNumber(1003)
  void clearSubmitBlockRequest() => $_clearField(1003);
  @$pb.TagNumber(1003)
  $2.SubmitBlockRequestMessage ensureSubmitBlockRequest() => $_ensure(45);

  @$pb.TagNumber(1004)
  $2.SubmitBlockResponseMessage get submitBlockResponse => $_getN(46);
  @$pb.TagNumber(1004)
  set submitBlockResponse($2.SubmitBlockResponseMessage value) =>
      $_setField(1004, value);
  @$pb.TagNumber(1004)
  $core.bool hasSubmitBlockResponse() => $_has(46);
  @$pb.TagNumber(1004)
  void clearSubmitBlockResponse() => $_clearField(1004);
  @$pb.TagNumber(1004)
  $2.SubmitBlockResponseMessage ensureSubmitBlockResponse() => $_ensure(46);

  @$pb.TagNumber(1005)
  $2.GetBlockTemplateRequestMessage get getBlockTemplateRequest => $_getN(47);
  @$pb.TagNumber(1005)
  set getBlockTemplateRequest($2.GetBlockTemplateRequestMessage value) =>
      $_setField(1005, value);
  @$pb.TagNumber(1005)
  $core.bool hasGetBlockTemplateRequest() => $_has(47);
  @$pb.TagNumber(1005)
  void clearGetBlockTemplateRequest() => $_clearField(1005);
  @$pb.TagNumber(1005)
  $2.GetBlockTemplateRequestMessage ensureGetBlockTemplateRequest() =>
      $_ensure(47);

  @$pb.TagNumber(1006)
  $2.GetBlockTemplateResponseMessage get getBlockTemplateResponse => $_getN(48);
  @$pb.TagNumber(1006)
  set getBlockTemplateResponse($2.GetBlockTemplateResponseMessage value) =>
      $_setField(1006, value);
  @$pb.TagNumber(1006)
  $core.bool hasGetBlockTemplateResponse() => $_has(48);
  @$pb.TagNumber(1006)
  void clearGetBlockTemplateResponse() => $_clearField(1006);
  @$pb.TagNumber(1006)
  $2.GetBlockTemplateResponseMessage ensureGetBlockTemplateResponse() =>
      $_ensure(48);

  @$pb.TagNumber(1007)
  $2.NotifyBlockAddedRequestMessage get notifyBlockAddedRequest => $_getN(49);
  @$pb.TagNumber(1007)
  set notifyBlockAddedRequest($2.NotifyBlockAddedRequestMessage value) =>
      $_setField(1007, value);
  @$pb.TagNumber(1007)
  $core.bool hasNotifyBlockAddedRequest() => $_has(49);
  @$pb.TagNumber(1007)
  void clearNotifyBlockAddedRequest() => $_clearField(1007);
  @$pb.TagNumber(1007)
  $2.NotifyBlockAddedRequestMessage ensureNotifyBlockAddedRequest() =>
      $_ensure(49);

  @$pb.TagNumber(1008)
  $2.NotifyBlockAddedResponseMessage get notifyBlockAddedResponse => $_getN(50);
  @$pb.TagNumber(1008)
  set notifyBlockAddedResponse($2.NotifyBlockAddedResponseMessage value) =>
      $_setField(1008, value);
  @$pb.TagNumber(1008)
  $core.bool hasNotifyBlockAddedResponse() => $_has(50);
  @$pb.TagNumber(1008)
  void clearNotifyBlockAddedResponse() => $_clearField(1008);
  @$pb.TagNumber(1008)
  $2.NotifyBlockAddedResponseMessage ensureNotifyBlockAddedResponse() =>
      $_ensure(50);

  @$pb.TagNumber(1009)
  $2.BlockAddedNotificationMessage get blockAddedNotification => $_getN(51);
  @$pb.TagNumber(1009)
  set blockAddedNotification($2.BlockAddedNotificationMessage value) =>
      $_setField(1009, value);
  @$pb.TagNumber(1009)
  $core.bool hasBlockAddedNotification() => $_has(51);
  @$pb.TagNumber(1009)
  void clearBlockAddedNotification() => $_clearField(1009);
  @$pb.TagNumber(1009)
  $2.BlockAddedNotificationMessage ensureBlockAddedNotification() =>
      $_ensure(51);

  @$pb.TagNumber(1010)
  $2.GetPeerAddressesRequestMessage get getPeerAddressesRequest => $_getN(52);
  @$pb.TagNumber(1010)
  set getPeerAddressesRequest($2.GetPeerAddressesRequestMessage value) =>
      $_setField(1010, value);
  @$pb.TagNumber(1010)
  $core.bool hasGetPeerAddressesRequest() => $_has(52);
  @$pb.TagNumber(1010)
  void clearGetPeerAddressesRequest() => $_clearField(1010);
  @$pb.TagNumber(1010)
  $2.GetPeerAddressesRequestMessage ensureGetPeerAddressesRequest() =>
      $_ensure(52);

  @$pb.TagNumber(1011)
  $2.GetPeerAddressesResponseMessage get getPeerAddressesResponse => $_getN(53);
  @$pb.TagNumber(1011)
  set getPeerAddressesResponse($2.GetPeerAddressesResponseMessage value) =>
      $_setField(1011, value);
  @$pb.TagNumber(1011)
  $core.bool hasGetPeerAddressesResponse() => $_has(53);
  @$pb.TagNumber(1011)
  void clearGetPeerAddressesResponse() => $_clearField(1011);
  @$pb.TagNumber(1011)
  $2.GetPeerAddressesResponseMessage ensureGetPeerAddressesResponse() =>
      $_ensure(53);

  @$pb.TagNumber(1012)
  $2.GetSelectedTipHashRequestMessage get getSelectedTipHashRequest =>
      $_getN(54);
  @$pb.TagNumber(1012)
  set getSelectedTipHashRequest($2.GetSelectedTipHashRequestMessage value) =>
      $_setField(1012, value);
  @$pb.TagNumber(1012)
  $core.bool hasGetSelectedTipHashRequest() => $_has(54);
  @$pb.TagNumber(1012)
  void clearGetSelectedTipHashRequest() => $_clearField(1012);
  @$pb.TagNumber(1012)
  $2.GetSelectedTipHashRequestMessage ensureGetSelectedTipHashRequest() =>
      $_ensure(54);

  @$pb.TagNumber(1013)
  $2.GetSelectedTipHashResponseMessage get getSelectedTipHashResponse =>
      $_getN(55);
  @$pb.TagNumber(1013)
  set getSelectedTipHashResponse($2.GetSelectedTipHashResponseMessage value) =>
      $_setField(1013, value);
  @$pb.TagNumber(1013)
  $core.bool hasGetSelectedTipHashResponse() => $_has(55);
  @$pb.TagNumber(1013)
  void clearGetSelectedTipHashResponse() => $_clearField(1013);
  @$pb.TagNumber(1013)
  $2.GetSelectedTipHashResponseMessage ensureGetSelectedTipHashResponse() =>
      $_ensure(55);

  @$pb.TagNumber(1014)
  $2.GetMempoolEntryRequestMessage get getMempoolEntryRequest => $_getN(56);
  @$pb.TagNumber(1014)
  set getMempoolEntryRequest($2.GetMempoolEntryRequestMessage value) =>
      $_setField(1014, value);
  @$pb.TagNumber(1014)
  $core.bool hasGetMempoolEntryRequest() => $_has(56);
  @$pb.TagNumber(1014)
  void clearGetMempoolEntryRequest() => $_clearField(1014);
  @$pb.TagNumber(1014)
  $2.GetMempoolEntryRequestMessage ensureGetMempoolEntryRequest() =>
      $_ensure(56);

  @$pb.TagNumber(1015)
  $2.GetMempoolEntryResponseMessage get getMempoolEntryResponse => $_getN(57);
  @$pb.TagNumber(1015)
  set getMempoolEntryResponse($2.GetMempoolEntryResponseMessage value) =>
      $_setField(1015, value);
  @$pb.TagNumber(1015)
  $core.bool hasGetMempoolEntryResponse() => $_has(57);
  @$pb.TagNumber(1015)
  void clearGetMempoolEntryResponse() => $_clearField(1015);
  @$pb.TagNumber(1015)
  $2.GetMempoolEntryResponseMessage ensureGetMempoolEntryResponse() =>
      $_ensure(57);

  @$pb.TagNumber(1016)
  $2.GetConnectedPeerInfoRequestMessage get getConnectedPeerInfoRequest =>
      $_getN(58);
  @$pb.TagNumber(1016)
  set getConnectedPeerInfoRequest(
          $2.GetConnectedPeerInfoRequestMessage value) =>
      $_setField(1016, value);
  @$pb.TagNumber(1016)
  $core.bool hasGetConnectedPeerInfoRequest() => $_has(58);
  @$pb.TagNumber(1016)
  void clearGetConnectedPeerInfoRequest() => $_clearField(1016);
  @$pb.TagNumber(1016)
  $2.GetConnectedPeerInfoRequestMessage ensureGetConnectedPeerInfoRequest() =>
      $_ensure(58);

  @$pb.TagNumber(1017)
  $2.GetConnectedPeerInfoResponseMessage get getConnectedPeerInfoResponse =>
      $_getN(59);
  @$pb.TagNumber(1017)
  set getConnectedPeerInfoResponse(
          $2.GetConnectedPeerInfoResponseMessage value) =>
      $_setField(1017, value);
  @$pb.TagNumber(1017)
  $core.bool hasGetConnectedPeerInfoResponse() => $_has(59);
  @$pb.TagNumber(1017)
  void clearGetConnectedPeerInfoResponse() => $_clearField(1017);
  @$pb.TagNumber(1017)
  $2.GetConnectedPeerInfoResponseMessage ensureGetConnectedPeerInfoResponse() =>
      $_ensure(59);

  @$pb.TagNumber(1018)
  $2.AddPeerRequestMessage get addPeerRequest => $_getN(60);
  @$pb.TagNumber(1018)
  set addPeerRequest($2.AddPeerRequestMessage value) => $_setField(1018, value);
  @$pb.TagNumber(1018)
  $core.bool hasAddPeerRequest() => $_has(60);
  @$pb.TagNumber(1018)
  void clearAddPeerRequest() => $_clearField(1018);
  @$pb.TagNumber(1018)
  $2.AddPeerRequestMessage ensureAddPeerRequest() => $_ensure(60);

  @$pb.TagNumber(1019)
  $2.AddPeerResponseMessage get addPeerResponse => $_getN(61);
  @$pb.TagNumber(1019)
  set addPeerResponse($2.AddPeerResponseMessage value) =>
      $_setField(1019, value);
  @$pb.TagNumber(1019)
  $core.bool hasAddPeerResponse() => $_has(61);
  @$pb.TagNumber(1019)
  void clearAddPeerResponse() => $_clearField(1019);
  @$pb.TagNumber(1019)
  $2.AddPeerResponseMessage ensureAddPeerResponse() => $_ensure(61);

  @$pb.TagNumber(1020)
  $2.SubmitTransactionRequestMessage get submitTransactionRequest => $_getN(62);
  @$pb.TagNumber(1020)
  set submitTransactionRequest($2.SubmitTransactionRequestMessage value) =>
      $_setField(1020, value);
  @$pb.TagNumber(1020)
  $core.bool hasSubmitTransactionRequest() => $_has(62);
  @$pb.TagNumber(1020)
  void clearSubmitTransactionRequest() => $_clearField(1020);
  @$pb.TagNumber(1020)
  $2.SubmitTransactionRequestMessage ensureSubmitTransactionRequest() =>
      $_ensure(62);

  @$pb.TagNumber(1021)
  $2.SubmitTransactionResponseMessage get submitTransactionResponse =>
      $_getN(63);
  @$pb.TagNumber(1021)
  set submitTransactionResponse($2.SubmitTransactionResponseMessage value) =>
      $_setField(1021, value);
  @$pb.TagNumber(1021)
  $core.bool hasSubmitTransactionResponse() => $_has(63);
  @$pb.TagNumber(1021)
  void clearSubmitTransactionResponse() => $_clearField(1021);
  @$pb.TagNumber(1021)
  $2.SubmitTransactionResponseMessage ensureSubmitTransactionResponse() =>
      $_ensure(63);

  @$pb.TagNumber(1022)
  $2.NotifyVirtualSelectedParentChainChangedRequestMessage
      get notifyVirtualSelectedParentChainChangedRequest => $_getN(64);
  @$pb.TagNumber(1022)
  set notifyVirtualSelectedParentChainChangedRequest(
          $2.NotifyVirtualSelectedParentChainChangedRequestMessage value) =>
      $_setField(1022, value);
  @$pb.TagNumber(1022)
  $core.bool hasNotifyVirtualSelectedParentChainChangedRequest() => $_has(64);
  @$pb.TagNumber(1022)
  void clearNotifyVirtualSelectedParentChainChangedRequest() =>
      $_clearField(1022);
  @$pb.TagNumber(1022)
  $2.NotifyVirtualSelectedParentChainChangedRequestMessage
      ensureNotifyVirtualSelectedParentChainChangedRequest() => $_ensure(64);

  @$pb.TagNumber(1023)
  $2.NotifyVirtualSelectedParentChainChangedResponseMessage
      get notifyVirtualSelectedParentChainChangedResponse => $_getN(65);
  @$pb.TagNumber(1023)
  set notifyVirtualSelectedParentChainChangedResponse(
          $2.NotifyVirtualSelectedParentChainChangedResponseMessage value) =>
      $_setField(1023, value);
  @$pb.TagNumber(1023)
  $core.bool hasNotifyVirtualSelectedParentChainChangedResponse() => $_has(65);
  @$pb.TagNumber(1023)
  void clearNotifyVirtualSelectedParentChainChangedResponse() =>
      $_clearField(1023);
  @$pb.TagNumber(1023)
  $2.NotifyVirtualSelectedParentChainChangedResponseMessage
      ensureNotifyVirtualSelectedParentChainChangedResponse() => $_ensure(65);

  @$pb.TagNumber(1024)
  $2.VirtualSelectedParentChainChangedNotificationMessage
      get virtualSelectedParentChainChangedNotification => $_getN(66);
  @$pb.TagNumber(1024)
  set virtualSelectedParentChainChangedNotification(
          $2.VirtualSelectedParentChainChangedNotificationMessage value) =>
      $_setField(1024, value);
  @$pb.TagNumber(1024)
  $core.bool hasVirtualSelectedParentChainChangedNotification() => $_has(66);
  @$pb.TagNumber(1024)
  void clearVirtualSelectedParentChainChangedNotification() =>
      $_clearField(1024);
  @$pb.TagNumber(1024)
  $2.VirtualSelectedParentChainChangedNotificationMessage
      ensureVirtualSelectedParentChainChangedNotification() => $_ensure(66);

  @$pb.TagNumber(1025)
  $2.GetBlockRequestMessage get getBlockRequest => $_getN(67);
  @$pb.TagNumber(1025)
  set getBlockRequest($2.GetBlockRequestMessage value) =>
      $_setField(1025, value);
  @$pb.TagNumber(1025)
  $core.bool hasGetBlockRequest() => $_has(67);
  @$pb.TagNumber(1025)
  void clearGetBlockRequest() => $_clearField(1025);
  @$pb.TagNumber(1025)
  $2.GetBlockRequestMessage ensureGetBlockRequest() => $_ensure(67);

  @$pb.TagNumber(1026)
  $2.GetBlockResponseMessage get getBlockResponse => $_getN(68);
  @$pb.TagNumber(1026)
  set getBlockResponse($2.GetBlockResponseMessage value) =>
      $_setField(1026, value);
  @$pb.TagNumber(1026)
  $core.bool hasGetBlockResponse() => $_has(68);
  @$pb.TagNumber(1026)
  void clearGetBlockResponse() => $_clearField(1026);
  @$pb.TagNumber(1026)
  $2.GetBlockResponseMessage ensureGetBlockResponse() => $_ensure(68);

  @$pb.TagNumber(1027)
  $2.GetSubnetworkRequestMessage get getSubnetworkRequest => $_getN(69);
  @$pb.TagNumber(1027)
  set getSubnetworkRequest($2.GetSubnetworkRequestMessage value) =>
      $_setField(1027, value);
  @$pb.TagNumber(1027)
  $core.bool hasGetSubnetworkRequest() => $_has(69);
  @$pb.TagNumber(1027)
  void clearGetSubnetworkRequest() => $_clearField(1027);
  @$pb.TagNumber(1027)
  $2.GetSubnetworkRequestMessage ensureGetSubnetworkRequest() => $_ensure(69);

  @$pb.TagNumber(1028)
  $2.GetSubnetworkResponseMessage get getSubnetworkResponse => $_getN(70);
  @$pb.TagNumber(1028)
  set getSubnetworkResponse($2.GetSubnetworkResponseMessage value) =>
      $_setField(1028, value);
  @$pb.TagNumber(1028)
  $core.bool hasGetSubnetworkResponse() => $_has(70);
  @$pb.TagNumber(1028)
  void clearGetSubnetworkResponse() => $_clearField(1028);
  @$pb.TagNumber(1028)
  $2.GetSubnetworkResponseMessage ensureGetSubnetworkResponse() => $_ensure(70);

  @$pb.TagNumber(1029)
  $2.GetVirtualSelectedParentChainFromBlockRequestMessage
      get getVirtualSelectedParentChainFromBlockRequest => $_getN(71);
  @$pb.TagNumber(1029)
  set getVirtualSelectedParentChainFromBlockRequest(
          $2.GetVirtualSelectedParentChainFromBlockRequestMessage value) =>
      $_setField(1029, value);
  @$pb.TagNumber(1029)
  $core.bool hasGetVirtualSelectedParentChainFromBlockRequest() => $_has(71);
  @$pb.TagNumber(1029)
  void clearGetVirtualSelectedParentChainFromBlockRequest() =>
      $_clearField(1029);
  @$pb.TagNumber(1029)
  $2.GetVirtualSelectedParentChainFromBlockRequestMessage
      ensureGetVirtualSelectedParentChainFromBlockRequest() => $_ensure(71);

  @$pb.TagNumber(1030)
  $2.GetVirtualSelectedParentChainFromBlockResponseMessage
      get getVirtualSelectedParentChainFromBlockResponse => $_getN(72);
  @$pb.TagNumber(1030)
  set getVirtualSelectedParentChainFromBlockResponse(
          $2.GetVirtualSelectedParentChainFromBlockResponseMessage value) =>
      $_setField(1030, value);
  @$pb.TagNumber(1030)
  $core.bool hasGetVirtualSelectedParentChainFromBlockResponse() => $_has(72);
  @$pb.TagNumber(1030)
  void clearGetVirtualSelectedParentChainFromBlockResponse() =>
      $_clearField(1030);
  @$pb.TagNumber(1030)
  $2.GetVirtualSelectedParentChainFromBlockResponseMessage
      ensureGetVirtualSelectedParentChainFromBlockResponse() => $_ensure(72);

  @$pb.TagNumber(1031)
  $2.GetBlocksRequestMessage get getBlocksRequest => $_getN(73);
  @$pb.TagNumber(1031)
  set getBlocksRequest($2.GetBlocksRequestMessage value) =>
      $_setField(1031, value);
  @$pb.TagNumber(1031)
  $core.bool hasGetBlocksRequest() => $_has(73);
  @$pb.TagNumber(1031)
  void clearGetBlocksRequest() => $_clearField(1031);
  @$pb.TagNumber(1031)
  $2.GetBlocksRequestMessage ensureGetBlocksRequest() => $_ensure(73);

  @$pb.TagNumber(1032)
  $2.GetBlocksResponseMessage get getBlocksResponse => $_getN(74);
  @$pb.TagNumber(1032)
  set getBlocksResponse($2.GetBlocksResponseMessage value) =>
      $_setField(1032, value);
  @$pb.TagNumber(1032)
  $core.bool hasGetBlocksResponse() => $_has(74);
  @$pb.TagNumber(1032)
  void clearGetBlocksResponse() => $_clearField(1032);
  @$pb.TagNumber(1032)
  $2.GetBlocksResponseMessage ensureGetBlocksResponse() => $_ensure(74);

  @$pb.TagNumber(1033)
  $2.GetBlockCountRequestMessage get getBlockCountRequest => $_getN(75);
  @$pb.TagNumber(1033)
  set getBlockCountRequest($2.GetBlockCountRequestMessage value) =>
      $_setField(1033, value);
  @$pb.TagNumber(1033)
  $core.bool hasGetBlockCountRequest() => $_has(75);
  @$pb.TagNumber(1033)
  void clearGetBlockCountRequest() => $_clearField(1033);
  @$pb.TagNumber(1033)
  $2.GetBlockCountRequestMessage ensureGetBlockCountRequest() => $_ensure(75);

  @$pb.TagNumber(1034)
  $2.GetBlockCountResponseMessage get getBlockCountResponse => $_getN(76);
  @$pb.TagNumber(1034)
  set getBlockCountResponse($2.GetBlockCountResponseMessage value) =>
      $_setField(1034, value);
  @$pb.TagNumber(1034)
  $core.bool hasGetBlockCountResponse() => $_has(76);
  @$pb.TagNumber(1034)
  void clearGetBlockCountResponse() => $_clearField(1034);
  @$pb.TagNumber(1034)
  $2.GetBlockCountResponseMessage ensureGetBlockCountResponse() => $_ensure(76);

  @$pb.TagNumber(1035)
  $2.GetBlockDagInfoRequestMessage get getBlockDagInfoRequest => $_getN(77);
  @$pb.TagNumber(1035)
  set getBlockDagInfoRequest($2.GetBlockDagInfoRequestMessage value) =>
      $_setField(1035, value);
  @$pb.TagNumber(1035)
  $core.bool hasGetBlockDagInfoRequest() => $_has(77);
  @$pb.TagNumber(1035)
  void clearGetBlockDagInfoRequest() => $_clearField(1035);
  @$pb.TagNumber(1035)
  $2.GetBlockDagInfoRequestMessage ensureGetBlockDagInfoRequest() =>
      $_ensure(77);

  @$pb.TagNumber(1036)
  $2.GetBlockDagInfoResponseMessage get getBlockDagInfoResponse => $_getN(78);
  @$pb.TagNumber(1036)
  set getBlockDagInfoResponse($2.GetBlockDagInfoResponseMessage value) =>
      $_setField(1036, value);
  @$pb.TagNumber(1036)
  $core.bool hasGetBlockDagInfoResponse() => $_has(78);
  @$pb.TagNumber(1036)
  void clearGetBlockDagInfoResponse() => $_clearField(1036);
  @$pb.TagNumber(1036)
  $2.GetBlockDagInfoResponseMessage ensureGetBlockDagInfoResponse() =>
      $_ensure(78);

  @$pb.TagNumber(1037)
  $2.ResolveFinalityConflictRequestMessage get resolveFinalityConflictRequest =>
      $_getN(79);
  @$pb.TagNumber(1037)
  set resolveFinalityConflictRequest(
          $2.ResolveFinalityConflictRequestMessage value) =>
      $_setField(1037, value);
  @$pb.TagNumber(1037)
  $core.bool hasResolveFinalityConflictRequest() => $_has(79);
  @$pb.TagNumber(1037)
  void clearResolveFinalityConflictRequest() => $_clearField(1037);
  @$pb.TagNumber(1037)
  $2.ResolveFinalityConflictRequestMessage
      ensureResolveFinalityConflictRequest() => $_ensure(79);

  @$pb.TagNumber(1038)
  $2.ResolveFinalityConflictResponseMessage
      get resolveFinalityConflictResponse => $_getN(80);
  @$pb.TagNumber(1038)
  set resolveFinalityConflictResponse(
          $2.ResolveFinalityConflictResponseMessage value) =>
      $_setField(1038, value);
  @$pb.TagNumber(1038)
  $core.bool hasResolveFinalityConflictResponse() => $_has(80);
  @$pb.TagNumber(1038)
  void clearResolveFinalityConflictResponse() => $_clearField(1038);
  @$pb.TagNumber(1038)
  $2.ResolveFinalityConflictResponseMessage
      ensureResolveFinalityConflictResponse() => $_ensure(80);

  @$pb.TagNumber(1039)
  $2.NotifyFinalityConflictsRequestMessage get notifyFinalityConflictsRequest =>
      $_getN(81);
  @$pb.TagNumber(1039)
  set notifyFinalityConflictsRequest(
          $2.NotifyFinalityConflictsRequestMessage value) =>
      $_setField(1039, value);
  @$pb.TagNumber(1039)
  $core.bool hasNotifyFinalityConflictsRequest() => $_has(81);
  @$pb.TagNumber(1039)
  void clearNotifyFinalityConflictsRequest() => $_clearField(1039);
  @$pb.TagNumber(1039)
  $2.NotifyFinalityConflictsRequestMessage
      ensureNotifyFinalityConflictsRequest() => $_ensure(81);

  @$pb.TagNumber(1040)
  $2.NotifyFinalityConflictsResponseMessage
      get notifyFinalityConflictsResponse => $_getN(82);
  @$pb.TagNumber(1040)
  set notifyFinalityConflictsResponse(
          $2.NotifyFinalityConflictsResponseMessage value) =>
      $_setField(1040, value);
  @$pb.TagNumber(1040)
  $core.bool hasNotifyFinalityConflictsResponse() => $_has(82);
  @$pb.TagNumber(1040)
  void clearNotifyFinalityConflictsResponse() => $_clearField(1040);
  @$pb.TagNumber(1040)
  $2.NotifyFinalityConflictsResponseMessage
      ensureNotifyFinalityConflictsResponse() => $_ensure(82);

  @$pb.TagNumber(1041)
  $2.FinalityConflictNotificationMessage get finalityConflictNotification =>
      $_getN(83);
  @$pb.TagNumber(1041)
  set finalityConflictNotification(
          $2.FinalityConflictNotificationMessage value) =>
      $_setField(1041, value);
  @$pb.TagNumber(1041)
  $core.bool hasFinalityConflictNotification() => $_has(83);
  @$pb.TagNumber(1041)
  void clearFinalityConflictNotification() => $_clearField(1041);
  @$pb.TagNumber(1041)
  $2.FinalityConflictNotificationMessage ensureFinalityConflictNotification() =>
      $_ensure(83);

  @$pb.TagNumber(1042)
  $2.FinalityConflictResolvedNotificationMessage
      get finalityConflictResolvedNotification => $_getN(84);
  @$pb.TagNumber(1042)
  set finalityConflictResolvedNotification(
          $2.FinalityConflictResolvedNotificationMessage value) =>
      $_setField(1042, value);
  @$pb.TagNumber(1042)
  $core.bool hasFinalityConflictResolvedNotification() => $_has(84);
  @$pb.TagNumber(1042)
  void clearFinalityConflictResolvedNotification() => $_clearField(1042);
  @$pb.TagNumber(1042)
  $2.FinalityConflictResolvedNotificationMessage
      ensureFinalityConflictResolvedNotification() => $_ensure(84);

  @$pb.TagNumber(1043)
  $2.GetMempoolEntriesRequestMessage get getMempoolEntriesRequest => $_getN(85);
  @$pb.TagNumber(1043)
  set getMempoolEntriesRequest($2.GetMempoolEntriesRequestMessage value) =>
      $_setField(1043, value);
  @$pb.TagNumber(1043)
  $core.bool hasGetMempoolEntriesRequest() => $_has(85);
  @$pb.TagNumber(1043)
  void clearGetMempoolEntriesRequest() => $_clearField(1043);
  @$pb.TagNumber(1043)
  $2.GetMempoolEntriesRequestMessage ensureGetMempoolEntriesRequest() =>
      $_ensure(85);

  @$pb.TagNumber(1044)
  $2.GetMempoolEntriesResponseMessage get getMempoolEntriesResponse =>
      $_getN(86);
  @$pb.TagNumber(1044)
  set getMempoolEntriesResponse($2.GetMempoolEntriesResponseMessage value) =>
      $_setField(1044, value);
  @$pb.TagNumber(1044)
  $core.bool hasGetMempoolEntriesResponse() => $_has(86);
  @$pb.TagNumber(1044)
  void clearGetMempoolEntriesResponse() => $_clearField(1044);
  @$pb.TagNumber(1044)
  $2.GetMempoolEntriesResponseMessage ensureGetMempoolEntriesResponse() =>
      $_ensure(86);

  @$pb.TagNumber(1045)
  $2.ShutDownRequestMessage get shutDownRequest => $_getN(87);
  @$pb.TagNumber(1045)
  set shutDownRequest($2.ShutDownRequestMessage value) =>
      $_setField(1045, value);
  @$pb.TagNumber(1045)
  $core.bool hasShutDownRequest() => $_has(87);
  @$pb.TagNumber(1045)
  void clearShutDownRequest() => $_clearField(1045);
  @$pb.TagNumber(1045)
  $2.ShutDownRequestMessage ensureShutDownRequest() => $_ensure(87);

  @$pb.TagNumber(1046)
  $2.ShutDownResponseMessage get shutDownResponse => $_getN(88);
  @$pb.TagNumber(1046)
  set shutDownResponse($2.ShutDownResponseMessage value) =>
      $_setField(1046, value);
  @$pb.TagNumber(1046)
  $core.bool hasShutDownResponse() => $_has(88);
  @$pb.TagNumber(1046)
  void clearShutDownResponse() => $_clearField(1046);
  @$pb.TagNumber(1046)
  $2.ShutDownResponseMessage ensureShutDownResponse() => $_ensure(88);

  @$pb.TagNumber(1047)
  $2.GetHeadersRequestMessage get getHeadersRequest => $_getN(89);
  @$pb.TagNumber(1047)
  set getHeadersRequest($2.GetHeadersRequestMessage value) =>
      $_setField(1047, value);
  @$pb.TagNumber(1047)
  $core.bool hasGetHeadersRequest() => $_has(89);
  @$pb.TagNumber(1047)
  void clearGetHeadersRequest() => $_clearField(1047);
  @$pb.TagNumber(1047)
  $2.GetHeadersRequestMessage ensureGetHeadersRequest() => $_ensure(89);

  @$pb.TagNumber(1048)
  $2.GetHeadersResponseMessage get getHeadersResponse => $_getN(90);
  @$pb.TagNumber(1048)
  set getHeadersResponse($2.GetHeadersResponseMessage value) =>
      $_setField(1048, value);
  @$pb.TagNumber(1048)
  $core.bool hasGetHeadersResponse() => $_has(90);
  @$pb.TagNumber(1048)
  void clearGetHeadersResponse() => $_clearField(1048);
  @$pb.TagNumber(1048)
  $2.GetHeadersResponseMessage ensureGetHeadersResponse() => $_ensure(90);

  @$pb.TagNumber(1049)
  $2.NotifyUtxosChangedRequestMessage get notifyUtxosChangedRequest =>
      $_getN(91);
  @$pb.TagNumber(1049)
  set notifyUtxosChangedRequest($2.NotifyUtxosChangedRequestMessage value) =>
      $_setField(1049, value);
  @$pb.TagNumber(1049)
  $core.bool hasNotifyUtxosChangedRequest() => $_has(91);
  @$pb.TagNumber(1049)
  void clearNotifyUtxosChangedRequest() => $_clearField(1049);
  @$pb.TagNumber(1049)
  $2.NotifyUtxosChangedRequestMessage ensureNotifyUtxosChangedRequest() =>
      $_ensure(91);

  @$pb.TagNumber(1050)
  $2.NotifyUtxosChangedResponseMessage get notifyUtxosChangedResponse =>
      $_getN(92);
  @$pb.TagNumber(1050)
  set notifyUtxosChangedResponse($2.NotifyUtxosChangedResponseMessage value) =>
      $_setField(1050, value);
  @$pb.TagNumber(1050)
  $core.bool hasNotifyUtxosChangedResponse() => $_has(92);
  @$pb.TagNumber(1050)
  void clearNotifyUtxosChangedResponse() => $_clearField(1050);
  @$pb.TagNumber(1050)
  $2.NotifyUtxosChangedResponseMessage ensureNotifyUtxosChangedResponse() =>
      $_ensure(92);

  @$pb.TagNumber(1051)
  $2.UtxosChangedNotificationMessage get utxosChangedNotification => $_getN(93);
  @$pb.TagNumber(1051)
  set utxosChangedNotification($2.UtxosChangedNotificationMessage value) =>
      $_setField(1051, value);
  @$pb.TagNumber(1051)
  $core.bool hasUtxosChangedNotification() => $_has(93);
  @$pb.TagNumber(1051)
  void clearUtxosChangedNotification() => $_clearField(1051);
  @$pb.TagNumber(1051)
  $2.UtxosChangedNotificationMessage ensureUtxosChangedNotification() =>
      $_ensure(93);

  @$pb.TagNumber(1052)
  $2.GetUtxosByAddressesRequestMessage get getUtxosByAddressesRequest =>
      $_getN(94);
  @$pb.TagNumber(1052)
  set getUtxosByAddressesRequest($2.GetUtxosByAddressesRequestMessage value) =>
      $_setField(1052, value);
  @$pb.TagNumber(1052)
  $core.bool hasGetUtxosByAddressesRequest() => $_has(94);
  @$pb.TagNumber(1052)
  void clearGetUtxosByAddressesRequest() => $_clearField(1052);
  @$pb.TagNumber(1052)
  $2.GetUtxosByAddressesRequestMessage ensureGetUtxosByAddressesRequest() =>
      $_ensure(94);

  @$pb.TagNumber(1053)
  $2.GetUtxosByAddressesResponseMessage get getUtxosByAddressesResponse =>
      $_getN(95);
  @$pb.TagNumber(1053)
  set getUtxosByAddressesResponse(
          $2.GetUtxosByAddressesResponseMessage value) =>
      $_setField(1053, value);
  @$pb.TagNumber(1053)
  $core.bool hasGetUtxosByAddressesResponse() => $_has(95);
  @$pb.TagNumber(1053)
  void clearGetUtxosByAddressesResponse() => $_clearField(1053);
  @$pb.TagNumber(1053)
  $2.GetUtxosByAddressesResponseMessage ensureGetUtxosByAddressesResponse() =>
      $_ensure(95);

  @$pb.TagNumber(1054)
  $2.GetVirtualSelectedParentBlueScoreRequestMessage
      get getVirtualSelectedParentBlueScoreRequest => $_getN(96);
  @$pb.TagNumber(1054)
  set getVirtualSelectedParentBlueScoreRequest(
          $2.GetVirtualSelectedParentBlueScoreRequestMessage value) =>
      $_setField(1054, value);
  @$pb.TagNumber(1054)
  $core.bool hasGetVirtualSelectedParentBlueScoreRequest() => $_has(96);
  @$pb.TagNumber(1054)
  void clearGetVirtualSelectedParentBlueScoreRequest() => $_clearField(1054);
  @$pb.TagNumber(1054)
  $2.GetVirtualSelectedParentBlueScoreRequestMessage
      ensureGetVirtualSelectedParentBlueScoreRequest() => $_ensure(96);

  @$pb.TagNumber(1055)
  $2.GetVirtualSelectedParentBlueScoreResponseMessage
      get getVirtualSelectedParentBlueScoreResponse => $_getN(97);
  @$pb.TagNumber(1055)
  set getVirtualSelectedParentBlueScoreResponse(
          $2.GetVirtualSelectedParentBlueScoreResponseMessage value) =>
      $_setField(1055, value);
  @$pb.TagNumber(1055)
  $core.bool hasGetVirtualSelectedParentBlueScoreResponse() => $_has(97);
  @$pb.TagNumber(1055)
  void clearGetVirtualSelectedParentBlueScoreResponse() => $_clearField(1055);
  @$pb.TagNumber(1055)
  $2.GetVirtualSelectedParentBlueScoreResponseMessage
      ensureGetVirtualSelectedParentBlueScoreResponse() => $_ensure(97);

  @$pb.TagNumber(1056)
  $2.NotifyVirtualSelectedParentBlueScoreChangedRequestMessage
      get notifyVirtualSelectedParentBlueScoreChangedRequest => $_getN(98);
  @$pb.TagNumber(1056)
  set notifyVirtualSelectedParentBlueScoreChangedRequest(
          $2.NotifyVirtualSelectedParentBlueScoreChangedRequestMessage value) =>
      $_setField(1056, value);
  @$pb.TagNumber(1056)
  $core.bool hasNotifyVirtualSelectedParentBlueScoreChangedRequest() =>
      $_has(98);
  @$pb.TagNumber(1056)
  void clearNotifyVirtualSelectedParentBlueScoreChangedRequest() =>
      $_clearField(1056);
  @$pb.TagNumber(1056)
  $2.NotifyVirtualSelectedParentBlueScoreChangedRequestMessage
      ensureNotifyVirtualSelectedParentBlueScoreChangedRequest() =>
          $_ensure(98);

  @$pb.TagNumber(1057)
  $2.NotifyVirtualSelectedParentBlueScoreChangedResponseMessage
      get notifyVirtualSelectedParentBlueScoreChangedResponse => $_getN(99);
  @$pb.TagNumber(1057)
  set notifyVirtualSelectedParentBlueScoreChangedResponse(
          $2.NotifyVirtualSelectedParentBlueScoreChangedResponseMessage
              value) =>
      $_setField(1057, value);
  @$pb.TagNumber(1057)
  $core.bool hasNotifyVirtualSelectedParentBlueScoreChangedResponse() =>
      $_has(99);
  @$pb.TagNumber(1057)
  void clearNotifyVirtualSelectedParentBlueScoreChangedResponse() =>
      $_clearField(1057);
  @$pb.TagNumber(1057)
  $2.NotifyVirtualSelectedParentBlueScoreChangedResponseMessage
      ensureNotifyVirtualSelectedParentBlueScoreChangedResponse() =>
          $_ensure(99);

  @$pb.TagNumber(1058)
  $2.VirtualSelectedParentBlueScoreChangedNotificationMessage
      get virtualSelectedParentBlueScoreChangedNotification => $_getN(100);
  @$pb.TagNumber(1058)
  set virtualSelectedParentBlueScoreChangedNotification(
          $2.VirtualSelectedParentBlueScoreChangedNotificationMessage value) =>
      $_setField(1058, value);
  @$pb.TagNumber(1058)
  $core.bool hasVirtualSelectedParentBlueScoreChangedNotification() =>
      $_has(100);
  @$pb.TagNumber(1058)
  void clearVirtualSelectedParentBlueScoreChangedNotification() =>
      $_clearField(1058);
  @$pb.TagNumber(1058)
  $2.VirtualSelectedParentBlueScoreChangedNotificationMessage
      ensureVirtualSelectedParentBlueScoreChangedNotification() =>
          $_ensure(100);

  @$pb.TagNumber(1059)
  $2.BanRequestMessage get banRequest => $_getN(101);
  @$pb.TagNumber(1059)
  set banRequest($2.BanRequestMessage value) => $_setField(1059, value);
  @$pb.TagNumber(1059)
  $core.bool hasBanRequest() => $_has(101);
  @$pb.TagNumber(1059)
  void clearBanRequest() => $_clearField(1059);
  @$pb.TagNumber(1059)
  $2.BanRequestMessage ensureBanRequest() => $_ensure(101);

  @$pb.TagNumber(1060)
  $2.BanResponseMessage get banResponse => $_getN(102);
  @$pb.TagNumber(1060)
  set banResponse($2.BanResponseMessage value) => $_setField(1060, value);
  @$pb.TagNumber(1060)
  $core.bool hasBanResponse() => $_has(102);
  @$pb.TagNumber(1060)
  void clearBanResponse() => $_clearField(1060);
  @$pb.TagNumber(1060)
  $2.BanResponseMessage ensureBanResponse() => $_ensure(102);

  @$pb.TagNumber(1061)
  $2.UnbanRequestMessage get unbanRequest => $_getN(103);
  @$pb.TagNumber(1061)
  set unbanRequest($2.UnbanRequestMessage value) => $_setField(1061, value);
  @$pb.TagNumber(1061)
  $core.bool hasUnbanRequest() => $_has(103);
  @$pb.TagNumber(1061)
  void clearUnbanRequest() => $_clearField(1061);
  @$pb.TagNumber(1061)
  $2.UnbanRequestMessage ensureUnbanRequest() => $_ensure(103);

  @$pb.TagNumber(1062)
  $2.UnbanResponseMessage get unbanResponse => $_getN(104);
  @$pb.TagNumber(1062)
  set unbanResponse($2.UnbanResponseMessage value) => $_setField(1062, value);
  @$pb.TagNumber(1062)
  $core.bool hasUnbanResponse() => $_has(104);
  @$pb.TagNumber(1062)
  void clearUnbanResponse() => $_clearField(1062);
  @$pb.TagNumber(1062)
  $2.UnbanResponseMessage ensureUnbanResponse() => $_ensure(104);

  @$pb.TagNumber(1063)
  $2.GetInfoRequestMessage get getInfoRequest => $_getN(105);
  @$pb.TagNumber(1063)
  set getInfoRequest($2.GetInfoRequestMessage value) => $_setField(1063, value);
  @$pb.TagNumber(1063)
  $core.bool hasGetInfoRequest() => $_has(105);
  @$pb.TagNumber(1063)
  void clearGetInfoRequest() => $_clearField(1063);
  @$pb.TagNumber(1063)
  $2.GetInfoRequestMessage ensureGetInfoRequest() => $_ensure(105);

  @$pb.TagNumber(1064)
  $2.GetInfoResponseMessage get getInfoResponse => $_getN(106);
  @$pb.TagNumber(1064)
  set getInfoResponse($2.GetInfoResponseMessage value) =>
      $_setField(1064, value);
  @$pb.TagNumber(1064)
  $core.bool hasGetInfoResponse() => $_has(106);
  @$pb.TagNumber(1064)
  void clearGetInfoResponse() => $_clearField(1064);
  @$pb.TagNumber(1064)
  $2.GetInfoResponseMessage ensureGetInfoResponse() => $_ensure(106);

  @$pb.TagNumber(1065)
  $2.StopNotifyingUtxosChangedRequestMessage
      get stopNotifyingUtxosChangedRequest => $_getN(107);
  @$pb.TagNumber(1065)
  set stopNotifyingUtxosChangedRequest(
          $2.StopNotifyingUtxosChangedRequestMessage value) =>
      $_setField(1065, value);
  @$pb.TagNumber(1065)
  $core.bool hasStopNotifyingUtxosChangedRequest() => $_has(107);
  @$pb.TagNumber(1065)
  void clearStopNotifyingUtxosChangedRequest() => $_clearField(1065);
  @$pb.TagNumber(1065)
  $2.StopNotifyingUtxosChangedRequestMessage
      ensureStopNotifyingUtxosChangedRequest() => $_ensure(107);

  @$pb.TagNumber(1066)
  $2.StopNotifyingUtxosChangedResponseMessage
      get stopNotifyingUtxosChangedResponse => $_getN(108);
  @$pb.TagNumber(1066)
  set stopNotifyingUtxosChangedResponse(
          $2.StopNotifyingUtxosChangedResponseMessage value) =>
      $_setField(1066, value);
  @$pb.TagNumber(1066)
  $core.bool hasStopNotifyingUtxosChangedResponse() => $_has(108);
  @$pb.TagNumber(1066)
  void clearStopNotifyingUtxosChangedResponse() => $_clearField(1066);
  @$pb.TagNumber(1066)
  $2.StopNotifyingUtxosChangedResponseMessage
      ensureStopNotifyingUtxosChangedResponse() => $_ensure(108);

  @$pb.TagNumber(1067)
  $2.NotifyPruningPointUTXOSetOverrideRequestMessage
      get notifyPruningPointUTXOSetOverrideRequest => $_getN(109);
  @$pb.TagNumber(1067)
  set notifyPruningPointUTXOSetOverrideRequest(
          $2.NotifyPruningPointUTXOSetOverrideRequestMessage value) =>
      $_setField(1067, value);
  @$pb.TagNumber(1067)
  $core.bool hasNotifyPruningPointUTXOSetOverrideRequest() => $_has(109);
  @$pb.TagNumber(1067)
  void clearNotifyPruningPointUTXOSetOverrideRequest() => $_clearField(1067);
  @$pb.TagNumber(1067)
  $2.NotifyPruningPointUTXOSetOverrideRequestMessage
      ensureNotifyPruningPointUTXOSetOverrideRequest() => $_ensure(109);

  @$pb.TagNumber(1068)
  $2.NotifyPruningPointUTXOSetOverrideResponseMessage
      get notifyPruningPointUTXOSetOverrideResponse => $_getN(110);
  @$pb.TagNumber(1068)
  set notifyPruningPointUTXOSetOverrideResponse(
          $2.NotifyPruningPointUTXOSetOverrideResponseMessage value) =>
      $_setField(1068, value);
  @$pb.TagNumber(1068)
  $core.bool hasNotifyPruningPointUTXOSetOverrideResponse() => $_has(110);
  @$pb.TagNumber(1068)
  void clearNotifyPruningPointUTXOSetOverrideResponse() => $_clearField(1068);
  @$pb.TagNumber(1068)
  $2.NotifyPruningPointUTXOSetOverrideResponseMessage
      ensureNotifyPruningPointUTXOSetOverrideResponse() => $_ensure(110);

  @$pb.TagNumber(1069)
  $2.PruningPointUTXOSetOverrideNotificationMessage
      get pruningPointUTXOSetOverrideNotification => $_getN(111);
  @$pb.TagNumber(1069)
  set pruningPointUTXOSetOverrideNotification(
          $2.PruningPointUTXOSetOverrideNotificationMessage value) =>
      $_setField(1069, value);
  @$pb.TagNumber(1069)
  $core.bool hasPruningPointUTXOSetOverrideNotification() => $_has(111);
  @$pb.TagNumber(1069)
  void clearPruningPointUTXOSetOverrideNotification() => $_clearField(1069);
  @$pb.TagNumber(1069)
  $2.PruningPointUTXOSetOverrideNotificationMessage
      ensurePruningPointUTXOSetOverrideNotification() => $_ensure(111);

  @$pb.TagNumber(1070)
  $2.StopNotifyingPruningPointUTXOSetOverrideRequestMessage
      get stopNotifyingPruningPointUTXOSetOverrideRequest => $_getN(112);
  @$pb.TagNumber(1070)
  set stopNotifyingPruningPointUTXOSetOverrideRequest(
          $2.StopNotifyingPruningPointUTXOSetOverrideRequestMessage value) =>
      $_setField(1070, value);
  @$pb.TagNumber(1070)
  $core.bool hasStopNotifyingPruningPointUTXOSetOverrideRequest() => $_has(112);
  @$pb.TagNumber(1070)
  void clearStopNotifyingPruningPointUTXOSetOverrideRequest() =>
      $_clearField(1070);
  @$pb.TagNumber(1070)
  $2.StopNotifyingPruningPointUTXOSetOverrideRequestMessage
      ensureStopNotifyingPruningPointUTXOSetOverrideRequest() => $_ensure(112);

  @$pb.TagNumber(1071)
  $2.StopNotifyingPruningPointUTXOSetOverrideResponseMessage
      get stopNotifyingPruningPointUTXOSetOverrideResponse => $_getN(113);
  @$pb.TagNumber(1071)
  set stopNotifyingPruningPointUTXOSetOverrideResponse(
          $2.StopNotifyingPruningPointUTXOSetOverrideResponseMessage value) =>
      $_setField(1071, value);
  @$pb.TagNumber(1071)
  $core.bool hasStopNotifyingPruningPointUTXOSetOverrideResponse() =>
      $_has(113);
  @$pb.TagNumber(1071)
  void clearStopNotifyingPruningPointUTXOSetOverrideResponse() =>
      $_clearField(1071);
  @$pb.TagNumber(1071)
  $2.StopNotifyingPruningPointUTXOSetOverrideResponseMessage
      ensureStopNotifyingPruningPointUTXOSetOverrideResponse() => $_ensure(113);

  @$pb.TagNumber(1072)
  $2.EstimateNetworkHashesPerSecondRequestMessage
      get estimateNetworkHashesPerSecondRequest => $_getN(114);
  @$pb.TagNumber(1072)
  set estimateNetworkHashesPerSecondRequest(
          $2.EstimateNetworkHashesPerSecondRequestMessage value) =>
      $_setField(1072, value);
  @$pb.TagNumber(1072)
  $core.bool hasEstimateNetworkHashesPerSecondRequest() => $_has(114);
  @$pb.TagNumber(1072)
  void clearEstimateNetworkHashesPerSecondRequest() => $_clearField(1072);
  @$pb.TagNumber(1072)
  $2.EstimateNetworkHashesPerSecondRequestMessage
      ensureEstimateNetworkHashesPerSecondRequest() => $_ensure(114);

  @$pb.TagNumber(1073)
  $2.EstimateNetworkHashesPerSecondResponseMessage
      get estimateNetworkHashesPerSecondResponse => $_getN(115);
  @$pb.TagNumber(1073)
  set estimateNetworkHashesPerSecondResponse(
          $2.EstimateNetworkHashesPerSecondResponseMessage value) =>
      $_setField(1073, value);
  @$pb.TagNumber(1073)
  $core.bool hasEstimateNetworkHashesPerSecondResponse() => $_has(115);
  @$pb.TagNumber(1073)
  void clearEstimateNetworkHashesPerSecondResponse() => $_clearField(1073);
  @$pb.TagNumber(1073)
  $2.EstimateNetworkHashesPerSecondResponseMessage
      ensureEstimateNetworkHashesPerSecondResponse() => $_ensure(115);

  @$pb.TagNumber(1074)
  $2.NotifyVirtualDaaScoreChangedRequestMessage
      get notifyVirtualDaaScoreChangedRequest => $_getN(116);
  @$pb.TagNumber(1074)
  set notifyVirtualDaaScoreChangedRequest(
          $2.NotifyVirtualDaaScoreChangedRequestMessage value) =>
      $_setField(1074, value);
  @$pb.TagNumber(1074)
  $core.bool hasNotifyVirtualDaaScoreChangedRequest() => $_has(116);
  @$pb.TagNumber(1074)
  void clearNotifyVirtualDaaScoreChangedRequest() => $_clearField(1074);
  @$pb.TagNumber(1074)
  $2.NotifyVirtualDaaScoreChangedRequestMessage
      ensureNotifyVirtualDaaScoreChangedRequest() => $_ensure(116);

  @$pb.TagNumber(1075)
  $2.NotifyVirtualDaaScoreChangedResponseMessage
      get notifyVirtualDaaScoreChangedResponse => $_getN(117);
  @$pb.TagNumber(1075)
  set notifyVirtualDaaScoreChangedResponse(
          $2.NotifyVirtualDaaScoreChangedResponseMessage value) =>
      $_setField(1075, value);
  @$pb.TagNumber(1075)
  $core.bool hasNotifyVirtualDaaScoreChangedResponse() => $_has(117);
  @$pb.TagNumber(1075)
  void clearNotifyVirtualDaaScoreChangedResponse() => $_clearField(1075);
  @$pb.TagNumber(1075)
  $2.NotifyVirtualDaaScoreChangedResponseMessage
      ensureNotifyVirtualDaaScoreChangedResponse() => $_ensure(117);

  @$pb.TagNumber(1076)
  $2.VirtualDaaScoreChangedNotificationMessage
      get virtualDaaScoreChangedNotification => $_getN(118);
  @$pb.TagNumber(1076)
  set virtualDaaScoreChangedNotification(
          $2.VirtualDaaScoreChangedNotificationMessage value) =>
      $_setField(1076, value);
  @$pb.TagNumber(1076)
  $core.bool hasVirtualDaaScoreChangedNotification() => $_has(118);
  @$pb.TagNumber(1076)
  void clearVirtualDaaScoreChangedNotification() => $_clearField(1076);
  @$pb.TagNumber(1076)
  $2.VirtualDaaScoreChangedNotificationMessage
      ensureVirtualDaaScoreChangedNotification() => $_ensure(118);

  @$pb.TagNumber(1077)
  $2.GetBalanceByAddressRequestMessage get getBalanceByAddressRequest =>
      $_getN(119);
  @$pb.TagNumber(1077)
  set getBalanceByAddressRequest($2.GetBalanceByAddressRequestMessage value) =>
      $_setField(1077, value);
  @$pb.TagNumber(1077)
  $core.bool hasGetBalanceByAddressRequest() => $_has(119);
  @$pb.TagNumber(1077)
  void clearGetBalanceByAddressRequest() => $_clearField(1077);
  @$pb.TagNumber(1077)
  $2.GetBalanceByAddressRequestMessage ensureGetBalanceByAddressRequest() =>
      $_ensure(119);

  @$pb.TagNumber(1078)
  $2.GetBalanceByAddressResponseMessage get getBalanceByAddressResponse =>
      $_getN(120);
  @$pb.TagNumber(1078)
  set getBalanceByAddressResponse(
          $2.GetBalanceByAddressResponseMessage value) =>
      $_setField(1078, value);
  @$pb.TagNumber(1078)
  $core.bool hasGetBalanceByAddressResponse() => $_has(120);
  @$pb.TagNumber(1078)
  void clearGetBalanceByAddressResponse() => $_clearField(1078);
  @$pb.TagNumber(1078)
  $2.GetBalanceByAddressResponseMessage ensureGetBalanceByAddressResponse() =>
      $_ensure(120);

  @$pb.TagNumber(1079)
  $2.GetBalancesByAddressesRequestMessage get getBalancesByAddressesRequest =>
      $_getN(121);
  @$pb.TagNumber(1079)
  set getBalancesByAddressesRequest(
          $2.GetBalancesByAddressesRequestMessage value) =>
      $_setField(1079, value);
  @$pb.TagNumber(1079)
  $core.bool hasGetBalancesByAddressesRequest() => $_has(121);
  @$pb.TagNumber(1079)
  void clearGetBalancesByAddressesRequest() => $_clearField(1079);
  @$pb.TagNumber(1079)
  $2.GetBalancesByAddressesRequestMessage
      ensureGetBalancesByAddressesRequest() => $_ensure(121);

  @$pb.TagNumber(1080)
  $2.GetBalancesByAddressesResponseMessage get getBalancesByAddressesResponse =>
      $_getN(122);
  @$pb.TagNumber(1080)
  set getBalancesByAddressesResponse(
          $2.GetBalancesByAddressesResponseMessage value) =>
      $_setField(1080, value);
  @$pb.TagNumber(1080)
  $core.bool hasGetBalancesByAddressesResponse() => $_has(122);
  @$pb.TagNumber(1080)
  void clearGetBalancesByAddressesResponse() => $_clearField(1080);
  @$pb.TagNumber(1080)
  $2.GetBalancesByAddressesResponseMessage
      ensureGetBalancesByAddressesResponse() => $_ensure(122);

  @$pb.TagNumber(1081)
  $2.NotifyNewBlockTemplateRequestMessage get notifyNewBlockTemplateRequest =>
      $_getN(123);
  @$pb.TagNumber(1081)
  set notifyNewBlockTemplateRequest(
          $2.NotifyNewBlockTemplateRequestMessage value) =>
      $_setField(1081, value);
  @$pb.TagNumber(1081)
  $core.bool hasNotifyNewBlockTemplateRequest() => $_has(123);
  @$pb.TagNumber(1081)
  void clearNotifyNewBlockTemplateRequest() => $_clearField(1081);
  @$pb.TagNumber(1081)
  $2.NotifyNewBlockTemplateRequestMessage
      ensureNotifyNewBlockTemplateRequest() => $_ensure(123);

  @$pb.TagNumber(1082)
  $2.NotifyNewBlockTemplateResponseMessage get notifyNewBlockTemplateResponse =>
      $_getN(124);
  @$pb.TagNumber(1082)
  set notifyNewBlockTemplateResponse(
          $2.NotifyNewBlockTemplateResponseMessage value) =>
      $_setField(1082, value);
  @$pb.TagNumber(1082)
  $core.bool hasNotifyNewBlockTemplateResponse() => $_has(124);
  @$pb.TagNumber(1082)
  void clearNotifyNewBlockTemplateResponse() => $_clearField(1082);
  @$pb.TagNumber(1082)
  $2.NotifyNewBlockTemplateResponseMessage
      ensureNotifyNewBlockTemplateResponse() => $_ensure(124);

  @$pb.TagNumber(1083)
  $2.NewBlockTemplateNotificationMessage get newBlockTemplateNotification =>
      $_getN(125);
  @$pb.TagNumber(1083)
  set newBlockTemplateNotification(
          $2.NewBlockTemplateNotificationMessage value) =>
      $_setField(1083, value);
  @$pb.TagNumber(1083)
  $core.bool hasNewBlockTemplateNotification() => $_has(125);
  @$pb.TagNumber(1083)
  void clearNewBlockTemplateNotification() => $_clearField(1083);
  @$pb.TagNumber(1083)
  $2.NewBlockTemplateNotificationMessage ensureNewBlockTemplateNotification() =>
      $_ensure(125);

  @$pb.TagNumber(1084)
  $2.GetMempoolEntriesByAddressesRequestMessage
      get getMempoolEntriesByAddressesRequest => $_getN(126);
  @$pb.TagNumber(1084)
  set getMempoolEntriesByAddressesRequest(
          $2.GetMempoolEntriesByAddressesRequestMessage value) =>
      $_setField(1084, value);
  @$pb.TagNumber(1084)
  $core.bool hasGetMempoolEntriesByAddressesRequest() => $_has(126);
  @$pb.TagNumber(1084)
  void clearGetMempoolEntriesByAddressesRequest() => $_clearField(1084);
  @$pb.TagNumber(1084)
  $2.GetMempoolEntriesByAddressesRequestMessage
      ensureGetMempoolEntriesByAddressesRequest() => $_ensure(126);

  @$pb.TagNumber(1085)
  $2.GetMempoolEntriesByAddressesResponseMessage
      get getMempoolEntriesByAddressesResponse => $_getN(127);
  @$pb.TagNumber(1085)
  set getMempoolEntriesByAddressesResponse(
          $2.GetMempoolEntriesByAddressesResponseMessage value) =>
      $_setField(1085, value);
  @$pb.TagNumber(1085)
  $core.bool hasGetMempoolEntriesByAddressesResponse() => $_has(127);
  @$pb.TagNumber(1085)
  void clearGetMempoolEntriesByAddressesResponse() => $_clearField(1085);
  @$pb.TagNumber(1085)
  $2.GetMempoolEntriesByAddressesResponseMessage
      ensureGetMempoolEntriesByAddressesResponse() => $_ensure(127);

  @$pb.TagNumber(1086)
  $2.GetCoinSupplyRequestMessage get getCoinSupplyRequest => $_getN(128);
  @$pb.TagNumber(1086)
  set getCoinSupplyRequest($2.GetCoinSupplyRequestMessage value) =>
      $_setField(1086, value);
  @$pb.TagNumber(1086)
  $core.bool hasGetCoinSupplyRequest() => $_has(128);
  @$pb.TagNumber(1086)
  void clearGetCoinSupplyRequest() => $_clearField(1086);
  @$pb.TagNumber(1086)
  $2.GetCoinSupplyRequestMessage ensureGetCoinSupplyRequest() => $_ensure(128);

  @$pb.TagNumber(1087)
  $2.GetCoinSupplyResponseMessage get getCoinSupplyResponse => $_getN(129);
  @$pb.TagNumber(1087)
  set getCoinSupplyResponse($2.GetCoinSupplyResponseMessage value) =>
      $_setField(1087, value);
  @$pb.TagNumber(1087)
  $core.bool hasGetCoinSupplyResponse() => $_has(129);
  @$pb.TagNumber(1087)
  void clearGetCoinSupplyResponse() => $_clearField(1087);
  @$pb.TagNumber(1087)
  $2.GetCoinSupplyResponseMessage ensureGetCoinSupplyResponse() =>
      $_ensure(129);

  @$pb.TagNumber(1088)
  $2.GetBlockByTransactionIDRequestMessage get getBlockByTransactionIdRequest =>
      $_getN(130);
  @$pb.TagNumber(1088)
  set getBlockByTransactionIdRequest(
          $2.GetBlockByTransactionIDRequestMessage value) =>
      $_setField(1088, value);
  @$pb.TagNumber(1088)
  $core.bool hasGetBlockByTransactionIdRequest() => $_has(130);
  @$pb.TagNumber(1088)
  void clearGetBlockByTransactionIdRequest() => $_clearField(1088);
  @$pb.TagNumber(1088)
  $2.GetBlockByTransactionIDRequestMessage
      ensureGetBlockByTransactionIdRequest() => $_ensure(130);

  @$pb.TagNumber(1089)
  $2.GetBlockByTransactionIDResponseMessage
      get getBlockByTransactionIdResponse => $_getN(131);
  @$pb.TagNumber(1089)
  set getBlockByTransactionIdResponse(
          $2.GetBlockByTransactionIDResponseMessage value) =>
      $_setField(1089, value);
  @$pb.TagNumber(1089)
  $core.bool hasGetBlockByTransactionIdResponse() => $_has(131);
  @$pb.TagNumber(1089)
  void clearGetBlockByTransactionIdResponse() => $_clearField(1089);
  @$pb.TagNumber(1089)
  $2.GetBlockByTransactionIDResponseMessage
      ensureGetBlockByTransactionIdResponse() => $_ensure(131);

  @$pb.TagNumber(1090)
  $2.GetUsableAddressesRequestMessage get getUsableAddressesRequest =>
      $_getN(132);
  @$pb.TagNumber(1090)
  set getUsableAddressesRequest($2.GetUsableAddressesRequestMessage value) =>
      $_setField(1090, value);
  @$pb.TagNumber(1090)
  $core.bool hasGetUsableAddressesRequest() => $_has(132);
  @$pb.TagNumber(1090)
  void clearGetUsableAddressesRequest() => $_clearField(1090);
  @$pb.TagNumber(1090)
  $2.GetUsableAddressesRequestMessage ensureGetUsableAddressesRequest() =>
      $_ensure(132);

  @$pb.TagNumber(1091)
  $2.GetUsableAddressesResponseMessage get getUsableAddressesResponse =>
      $_getN(133);
  @$pb.TagNumber(1091)
  set getUsableAddressesResponse($2.GetUsableAddressesResponseMessage value) =>
      $_setField(1091, value);
  @$pb.TagNumber(1091)
  $core.bool hasGetUsableAddressesResponse() => $_has(133);
  @$pb.TagNumber(1091)
  void clearGetUsableAddressesResponse() => $_clearField(1091);
  @$pb.TagNumber(1091)
  $2.GetUsableAddressesResponseMessage ensureGetUsableAddressesResponse() =>
      $_ensure(133);

  @$pb.TagNumber(1092)
  $2.GetPaginatedUtxosByAddressesRequestMessage
      get getPaginatedUtxosByAddressesRequest => $_getN(134);
  @$pb.TagNumber(1092)
  set getPaginatedUtxosByAddressesRequest(
          $2.GetPaginatedUtxosByAddressesRequestMessage value) =>
      $_setField(1092, value);
  @$pb.TagNumber(1092)
  $core.bool hasGetPaginatedUtxosByAddressesRequest() => $_has(134);
  @$pb.TagNumber(1092)
  void clearGetPaginatedUtxosByAddressesRequest() => $_clearField(1092);
  @$pb.TagNumber(1092)
  $2.GetPaginatedUtxosByAddressesRequestMessage
      ensureGetPaginatedUtxosByAddressesRequest() => $_ensure(134);

  @$pb.TagNumber(1093)
  $2.GetPaginatedUtxosByAddressesResponseMessage
      get getPaginatedUtxosByAddressesResponse => $_getN(135);
  @$pb.TagNumber(1093)
  set getPaginatedUtxosByAddressesResponse(
          $2.GetPaginatedUtxosByAddressesResponseMessage value) =>
      $_setField(1093, value);
  @$pb.TagNumber(1093)
  $core.bool hasGetPaginatedUtxosByAddressesResponse() => $_has(135);
  @$pb.TagNumber(1093)
  void clearGetPaginatedUtxosByAddressesResponse() => $_clearField(1093);
  @$pb.TagNumber(1093)
  $2.GetPaginatedUtxosByAddressesResponseMessage
      ensureGetPaginatedUtxosByAddressesResponse() => $_ensure(135);

  @$pb.TagNumber(1094)
  $2.GetTransactionStatusRequestMessage get getTransactionStatusRequest =>
      $_getN(136);
  @$pb.TagNumber(1094)
  set getTransactionStatusRequest(
          $2.GetTransactionStatusRequestMessage value) =>
      $_setField(1094, value);
  @$pb.TagNumber(1094)
  $core.bool hasGetTransactionStatusRequest() => $_has(136);
  @$pb.TagNumber(1094)
  void clearGetTransactionStatusRequest() => $_clearField(1094);
  @$pb.TagNumber(1094)
  $2.GetTransactionStatusRequestMessage ensureGetTransactionStatusRequest() =>
      $_ensure(136);

  @$pb.TagNumber(1095)
  $2.GetTransactionStatusResponseMessage get getTransactionStatusResponse =>
      $_getN(137);
  @$pb.TagNumber(1095)
  set getTransactionStatusResponse(
          $2.GetTransactionStatusResponseMessage value) =>
      $_setField(1095, value);
  @$pb.TagNumber(1095)
  $core.bool hasGetTransactionStatusResponse() => $_has(137);
  @$pb.TagNumber(1095)
  void clearGetTransactionStatusResponse() => $_clearField(1095);
  @$pb.TagNumber(1095)
  $2.GetTransactionStatusResponseMessage ensureGetTransactionStatusResponse() =>
      $_ensure(137);

  @$pb.TagNumber(1100)
  $2.SubmitTransactionReplacementRequestMessage
      get submitTransactionReplacementRequest => $_getN(138);
  @$pb.TagNumber(1100)
  set submitTransactionReplacementRequest(
          $2.SubmitTransactionReplacementRequestMessage value) =>
      $_setField(1100, value);
  @$pb.TagNumber(1100)
  $core.bool hasSubmitTransactionReplacementRequest() => $_has(138);
  @$pb.TagNumber(1100)
  void clearSubmitTransactionReplacementRequest() => $_clearField(1100);
  @$pb.TagNumber(1100)
  $2.SubmitTransactionReplacementRequestMessage
      ensureSubmitTransactionReplacementRequest() => $_ensure(138);

  @$pb.TagNumber(1101)
  $2.SubmitTransactionReplacementResponseMessage
      get submitTransactionReplacementResponse => $_getN(139);
  @$pb.TagNumber(1101)
  set submitTransactionReplacementResponse(
          $2.SubmitTransactionReplacementResponseMessage value) =>
      $_setField(1101, value);
  @$pb.TagNumber(1101)
  $core.bool hasSubmitTransactionReplacementResponse() => $_has(139);
  @$pb.TagNumber(1101)
  void clearSubmitTransactionReplacementResponse() => $_clearField(1101);
  @$pb.TagNumber(1101)
  $2.SubmitTransactionReplacementResponseMessage
      ensureSubmitTransactionReplacementResponse() => $_ensure(139);

  @$pb.TagNumber(1106)
  $2.GetFeeEstimateRequestMessage get getFeeEstimateRequest => $_getN(140);
  @$pb.TagNumber(1106)
  set getFeeEstimateRequest($2.GetFeeEstimateRequestMessage value) =>
      $_setField(1106, value);
  @$pb.TagNumber(1106)
  $core.bool hasGetFeeEstimateRequest() => $_has(140);
  @$pb.TagNumber(1106)
  void clearGetFeeEstimateRequest() => $_clearField(1106);
  @$pb.TagNumber(1106)
  $2.GetFeeEstimateRequestMessage ensureGetFeeEstimateRequest() =>
      $_ensure(140);

  @$pb.TagNumber(1107)
  $2.GetFeeEstimateResponseMessage get getFeeEstimateResponse => $_getN(141);
  @$pb.TagNumber(1107)
  set getFeeEstimateResponse($2.GetFeeEstimateResponseMessage value) =>
      $_setField(1107, value);
  @$pb.TagNumber(1107)
  $core.bool hasGetFeeEstimateResponse() => $_has(141);
  @$pb.TagNumber(1107)
  void clearGetFeeEstimateResponse() => $_clearField(1107);
  @$pb.TagNumber(1107)
  $2.GetFeeEstimateResponseMessage ensureGetFeeEstimateResponse() =>
      $_ensure(141);

  @$pb.TagNumber(1108)
  $2.GetWalletUtxosRequestMessage get getWalletUtxosRequest => $_getN(142);
  @$pb.TagNumber(1108)
  set getWalletUtxosRequest($2.GetWalletUtxosRequestMessage value) =>
      $_setField(1108, value);
  @$pb.TagNumber(1108)
  $core.bool hasGetWalletUtxosRequest() => $_has(142);
  @$pb.TagNumber(1108)
  void clearGetWalletUtxosRequest() => $_clearField(1108);
  @$pb.TagNumber(1108)
  $2.GetWalletUtxosRequestMessage ensureGetWalletUtxosRequest() =>
      $_ensure(142);

  @$pb.TagNumber(1109)
  $2.GetWalletUtxosResponseMessage get getWalletUtxosResponse => $_getN(143);
  @$pb.TagNumber(1109)
  set getWalletUtxosResponse($2.GetWalletUtxosResponseMessage value) =>
      $_setField(1109, value);
  @$pb.TagNumber(1109)
  $core.bool hasGetWalletUtxosResponse() => $_has(143);
  @$pb.TagNumber(1109)
  void clearGetWalletUtxosResponse() => $_clearField(1109);
  @$pb.TagNumber(1109)
  $2.GetWalletUtxosResponseMessage ensureGetWalletUtxosResponse() =>
      $_ensure(143);

  @$pb.TagNumber(1110)
  $2.GetChainUpdatesRequestMessage get getChainUpdatesRequest => $_getN(144);
  @$pb.TagNumber(1110)
  set getChainUpdatesRequest($2.GetChainUpdatesRequestMessage value) =>
      $_setField(1110, value);
  @$pb.TagNumber(1110)
  $core.bool hasGetChainUpdatesRequest() => $_has(144);
  @$pb.TagNumber(1110)
  void clearGetChainUpdatesRequest() => $_clearField(1110);
  @$pb.TagNumber(1110)
  $2.GetChainUpdatesRequestMessage ensureGetChainUpdatesRequest() =>
      $_ensure(144);

  @$pb.TagNumber(1111)
  $2.GetChainUpdatesResponseMessage get getChainUpdatesResponse => $_getN(145);
  @$pb.TagNumber(1111)
  set getChainUpdatesResponse($2.GetChainUpdatesResponseMessage value) =>
      $_setField(1111, value);
  @$pb.TagNumber(1111)
  $core.bool hasGetChainUpdatesResponse() => $_has(145);
  @$pb.TagNumber(1111)
  void clearGetChainUpdatesResponse() => $_clearField(1111);
  @$pb.TagNumber(1111)
  $2.GetChainUpdatesResponseMessage ensureGetChainUpdatesResponse() =>
      $_ensure(145);

  @$pb.TagNumber(1112)
  $2.GetPruningPointUtxosRequestMessage get getPruningPointUtxosRequest =>
      $_getN(146);
  @$pb.TagNumber(1112)
  set getPruningPointUtxosRequest(
          $2.GetPruningPointUtxosRequestMessage value) =>
      $_setField(1112, value);
  @$pb.TagNumber(1112)
  $core.bool hasGetPruningPointUtxosRequest() => $_has(146);
  @$pb.TagNumber(1112)
  void clearGetPruningPointUtxosRequest() => $_clearField(1112);
  @$pb.TagNumber(1112)
  $2.GetPruningPointUtxosRequestMessage ensureGetPruningPointUtxosRequest() =>
      $_ensure(146);

  @$pb.TagNumber(1113)
  $2.GetPruningPointUtxosResponseMessage get getPruningPointUtxosResponse =>
      $_getN(147);
  @$pb.TagNumber(1113)
  set getPruningPointUtxosResponse(
          $2.GetPruningPointUtxosResponseMessage value) =>
      $_setField(1113, value);
  @$pb.TagNumber(1113)
  $core.bool hasGetPruningPointUtxosResponse() => $_has(147);
  @$pb.TagNumber(1113)
  void clearGetPruningPointUtxosResponse() => $_clearField(1113);
  @$pb.TagNumber(1113)
  $2.GetPruningPointUtxosResponseMessage ensureGetPruningPointUtxosResponse() =>
      $_ensure(147);

  @$pb.TagNumber(1114)
  $2.GetBlockRewardRequestMessage get getBlockRewardRequest => $_getN(148);
  @$pb.TagNumber(1114)
  set getBlockRewardRequest($2.GetBlockRewardRequestMessage value) =>
      $_setField(1114, value);
  @$pb.TagNumber(1114)
  $core.bool hasGetBlockRewardRequest() => $_has(148);
  @$pb.TagNumber(1114)
  void clearGetBlockRewardRequest() => $_clearField(1114);
  @$pb.TagNumber(1114)
  $2.GetBlockRewardRequestMessage ensureGetBlockRewardRequest() =>
      $_ensure(148);

  @$pb.TagNumber(1115)
  $2.GetBlockRewardResponseMessage get getBlockRewardResponse => $_getN(149);
  @$pb.TagNumber(1115)
  set getBlockRewardResponse($2.GetBlockRewardResponseMessage value) =>
      $_setField(1115, value);
  @$pb.TagNumber(1115)
  $core.bool hasGetBlockRewardResponse() => $_has(149);
  @$pb.TagNumber(1115)
  void clearGetBlockRewardResponse() => $_clearField(1115);
  @$pb.TagNumber(1115)
  $2.GetBlockRewardResponseMessage ensureGetBlockRewardResponse() =>
      $_ensure(149);

  @$pb.TagNumber(1116)
  $2.GetLatestBlocksRequestMessage get getLatestBlocksRequest => $_getN(150);
  @$pb.TagNumber(1116)
  set getLatestBlocksRequest($2.GetLatestBlocksRequestMessage value) =>
      $_setField(1116, value);
  @$pb.TagNumber(1116)
  $core.bool hasGetLatestBlocksRequest() => $_has(150);
  @$pb.TagNumber(1116)
  void clearGetLatestBlocksRequest() => $_clearField(1116);
  @$pb.TagNumber(1116)
  $2.GetLatestBlocksRequestMessage ensureGetLatestBlocksRequest() =>
      $_ensure(150);

  @$pb.TagNumber(1117)
  $2.GetLatestBlocksResponseMessage get getLatestBlocksResponse => $_getN(151);
  @$pb.TagNumber(1117)
  set getLatestBlocksResponse($2.GetLatestBlocksResponseMessage value) =>
      $_setField(1117, value);
  @$pb.TagNumber(1117)
  $core.bool hasGetLatestBlocksResponse() => $_has(151);
  @$pb.TagNumber(1117)
  void clearGetLatestBlocksResponse() => $_clearField(1117);
  @$pb.TagNumber(1117)
  $2.GetLatestBlocksResponseMessage ensureGetLatestBlocksResponse() =>
      $_ensure(151);

  @$pb.TagNumber(1118)
  $2.GetBlocksByBlueScoreRequestMessage get getBlocksByBlueScoreRequest =>
      $_getN(152);
  @$pb.TagNumber(1118)
  set getBlocksByBlueScoreRequest(
          $2.GetBlocksByBlueScoreRequestMessage value) =>
      $_setField(1118, value);
  @$pb.TagNumber(1118)
  $core.bool hasGetBlocksByBlueScoreRequest() => $_has(152);
  @$pb.TagNumber(1118)
  void clearGetBlocksByBlueScoreRequest() => $_clearField(1118);
  @$pb.TagNumber(1118)
  $2.GetBlocksByBlueScoreRequestMessage ensureGetBlocksByBlueScoreRequest() =>
      $_ensure(152);

  @$pb.TagNumber(1119)
  $2.GetBlocksByBlueScoreResponseMessage get getBlocksByBlueScoreResponse =>
      $_getN(153);
  @$pb.TagNumber(1119)
  set getBlocksByBlueScoreResponse(
          $2.GetBlocksByBlueScoreResponseMessage value) =>
      $_setField(1119, value);
  @$pb.TagNumber(1119)
  $core.bool hasGetBlocksByBlueScoreResponse() => $_has(153);
  @$pb.TagNumber(1119)
  void clearGetBlocksByBlueScoreResponse() => $_clearField(1119);
  @$pb.TagNumber(1119)
  $2.GetBlocksByBlueScoreResponseMessage ensureGetBlocksByBlueScoreResponse() =>
      $_ensure(153);

  @$pb.TagNumber(1120)
  $2.GetTransactionsRequestMessage get getTransactionsRequest => $_getN(154);
  @$pb.TagNumber(1120)
  set getTransactionsRequest($2.GetTransactionsRequestMessage value) =>
      $_setField(1120, value);
  @$pb.TagNumber(1120)
  $core.bool hasGetTransactionsRequest() => $_has(154);
  @$pb.TagNumber(1120)
  void clearGetTransactionsRequest() => $_clearField(1120);
  @$pb.TagNumber(1120)
  $2.GetTransactionsRequestMessage ensureGetTransactionsRequest() =>
      $_ensure(154);

  @$pb.TagNumber(1121)
  $2.GetTransactionsResponseMessage get getTransactionsResponse => $_getN(155);
  @$pb.TagNumber(1121)
  set getTransactionsResponse($2.GetTransactionsResponseMessage value) =>
      $_setField(1121, value);
  @$pb.TagNumber(1121)
  $core.bool hasGetTransactionsResponse() => $_has(155);
  @$pb.TagNumber(1121)
  void clearGetTransactionsResponse() => $_clearField(1121);
  @$pb.TagNumber(1121)
  $2.GetTransactionsResponseMessage ensureGetTransactionsResponse() =>
      $_ensure(155);

  @$pb.TagNumber(1122)
  $2.GetAddressBalancesRequestMessage get getAddressBalancesRequest =>
      $_getN(156);
  @$pb.TagNumber(1122)
  set getAddressBalancesRequest($2.GetAddressBalancesRequestMessage value) =>
      $_setField(1122, value);
  @$pb.TagNumber(1122)
  $core.bool hasGetAddressBalancesRequest() => $_has(156);
  @$pb.TagNumber(1122)
  void clearGetAddressBalancesRequest() => $_clearField(1122);
  @$pb.TagNumber(1122)
  $2.GetAddressBalancesRequestMessage ensureGetAddressBalancesRequest() =>
      $_ensure(156);

  @$pb.TagNumber(1123)
  $2.GetAddressBalancesResponseMessage get getAddressBalancesResponse =>
      $_getN(157);
  @$pb.TagNumber(1123)
  set getAddressBalancesResponse($2.GetAddressBalancesResponseMessage value) =>
      $_setField(1123, value);
  @$pb.TagNumber(1123)
  $core.bool hasGetAddressBalancesResponse() => $_has(157);
  @$pb.TagNumber(1123)
  void clearGetAddressBalancesResponse() => $_clearField(1123);
  @$pb.TagNumber(1123)
  $2.GetAddressBalancesResponseMessage ensureGetAddressBalancesResponse() =>
      $_ensure(157);

  @$pb.TagNumber(1124)
  $2.NotifyDagInfoChangedRequestMessage get notifyDagInfoChangedRequest =>
      $_getN(158);
  @$pb.TagNumber(1124)
  set notifyDagInfoChangedRequest(
          $2.NotifyDagInfoChangedRequestMessage value) =>
      $_setField(1124, value);
  @$pb.TagNumber(1124)
  $core.bool hasNotifyDagInfoChangedRequest() => $_has(158);
  @$pb.TagNumber(1124)
  void clearNotifyDagInfoChangedRequest() => $_clearField(1124);
  @$pb.TagNumber(1124)
  $2.NotifyDagInfoChangedRequestMessage ensureNotifyDagInfoChangedRequest() =>
      $_ensure(158);

  @$pb.TagNumber(1125)
  $2.NotifyDagInfoChangedResponseMessage get notifyDagInfoChangedResponse =>
      $_getN(159);
  @$pb.TagNumber(1125)
  set notifyDagInfoChangedResponse(
          $2.NotifyDagInfoChangedResponseMessage value) =>
      $_setField(1125, value);
  @$pb.TagNumber(1125)
  $core.bool hasNotifyDagInfoChangedResponse() => $_has(159);
  @$pb.TagNumber(1125)
  void clearNotifyDagInfoChangedResponse() => $_clearField(1125);
  @$pb.TagNumber(1125)
  $2.NotifyDagInfoChangedResponseMessage ensureNotifyDagInfoChangedResponse() =>
      $_ensure(159);

  @$pb.TagNumber(1126)
  $2.DagInfoChangedNotificationMessage get dagInfoChangedNotification =>
      $_getN(160);
  @$pb.TagNumber(1126)
  set dagInfoChangedNotification($2.DagInfoChangedNotificationMessage value) =>
      $_setField(1126, value);
  @$pb.TagNumber(1126)
  $core.bool hasDagInfoChangedNotification() => $_has(160);
  @$pb.TagNumber(1126)
  void clearDagInfoChangedNotification() => $_clearField(1126);
  @$pb.TagNumber(1126)
  $2.DagInfoChangedNotificationMessage ensureDagInfoChangedNotification() =>
      $_ensure(160);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
