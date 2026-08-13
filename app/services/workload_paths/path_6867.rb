# frozen_string_literal: true

module WorkloadPaths
  class Path6867
    INDEX = 6867
    MODEL_OFFSETS = [155, 197, 53, 94, 66, 59, 140, 166, 54, 16, 61, 35].freeze
    SALT = 88538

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
