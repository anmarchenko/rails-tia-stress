# frozen_string_literal: true

module WorkloadPaths
  class Path6333
    INDEX = 6333
    MODEL_OFFSETS = [43, 36, 83, 127, 62, 132, 129, 175, 169, 78, 76, 151].freeze
    SALT = 49998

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
