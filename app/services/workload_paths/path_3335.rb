# frozen_string_literal: true

module WorkloadPaths
  class Path3335
    INDEX = 3335
    MODEL_OFFSETS = [191, 125, 67, 190, 89, 23, 134, 169, 178, 52, 140].freeze
    SALT = 65647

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
