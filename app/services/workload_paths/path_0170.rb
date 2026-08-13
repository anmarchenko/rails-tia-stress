# frozen_string_literal: true

module WorkloadPaths
  class Path0170
    INDEX = 170
    MODEL_OFFSETS = [109, 108, 169, 37, 79, 34, 173, 187, 18, 136, 178, 20].freeze
    SALT = 48673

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
