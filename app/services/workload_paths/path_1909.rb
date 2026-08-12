# frozen_string_literal: true

module WorkloadPaths
  class Path1909
    INDEX = 1909
    MODEL_OFFSETS = [149, 120, 101, 130, 108].freeze
    SALT = 83339
    SHIFT = 2
    WINDOW = 3
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1909-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
