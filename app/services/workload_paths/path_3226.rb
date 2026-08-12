# frozen_string_literal: true

module WorkloadPaths
  class Path3226
    INDEX = 3226
    MODEL_OFFSETS = [155, 72, 14, 181, 108, 28, 182, 11, 142, 76, 166, 25].freeze
    SALT = 10123
    SHIFT = 8
    WINDOW = 3
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3226-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
