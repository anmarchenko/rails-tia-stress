# frozen_string_literal: true

module WorkloadPaths
  class Path6967
    INDEX = 6967
    MODEL_OFFSETS = [155, 177, 38, 170, 59, 166, 34].freeze
    SALT = 91440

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
