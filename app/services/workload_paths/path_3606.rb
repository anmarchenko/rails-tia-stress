# frozen_string_literal: true

module WorkloadPaths
  class Path3606
    INDEX = 3606
    MODEL_OFFSETS = [198, 136, 5, 193, 112, 133, 11, 9, 96, 152, 84, 169].freeze
    SALT = 73075
    SHIFT = 17
    WINDOW = 2
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3606-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
