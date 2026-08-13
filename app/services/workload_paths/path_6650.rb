# frozen_string_literal: true

module WorkloadPaths
  class Path6650
    INDEX = 6650
    MODEL_OFFSETS = [52, 36, 49, 178, 129, 94, 38, 166, 48, 71, 171].freeze
    SALT = 81021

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
