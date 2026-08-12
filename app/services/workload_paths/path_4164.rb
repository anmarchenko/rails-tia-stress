# frozen_string_literal: true

module WorkloadPaths
  class Path4164
    INDEX = 4164
    MODEL_OFFSETS = [26, 163, 98, 23, 4, 71, 18, 60, 178].freeze
    SALT = 36575
    SHIFT = 14
    WINDOW = 3
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4164-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
