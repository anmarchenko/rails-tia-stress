# frozen_string_literal: true

module WorkloadPaths
  class Path1569
    INDEX = 1569
    MODEL_OFFSETS = [193, 185, 4, 168, 142, 144, 109].freeze
    SALT = 53939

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
