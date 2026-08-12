# frozen_string_literal: true

module WorkloadPaths
  class Path5158
    INDEX = 5158
    MODEL_OFFSETS = [122, 112, 38, 73, 133, 157, 64, 129, 15, 21, 84].freeze
    SALT = 50325
    SHIFT = 18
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
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5158-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
