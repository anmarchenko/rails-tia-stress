# frozen_string_literal: true

module WorkloadPaths
  class Path1353
    INDEX = 1353
    MODEL_OFFSETS = [177, 40, 174, 144, 53, 101, 30, 152].freeze
    SALT = 51649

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
