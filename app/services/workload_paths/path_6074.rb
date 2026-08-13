# frozen_string_literal: true

module WorkloadPaths
  class Path6074
    INDEX = 6074
    MODEL_OFFSETS = [115, 32, 69, 197, 73, 29, 0, 140, 102, 184].freeze
    SALT = 35987

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
