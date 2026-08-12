# frozen_string_literal: true

module WorkloadPaths
  class Path6018
    INDEX = 6018
    MODEL_OFFSETS = [30, 138, 89, 146, 8, 126, 80, 153, 192, 170, 142, 17].freeze
    SALT = 63611
    SHIFT = 16
    WINDOW = 4
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6018-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
