# frozen_string_literal: true

module WorkloadPaths
  class Path6570
    INDEX = 6570
    MODEL_OFFSETS = [63, 169, 105, 194, 55, 77, 39, 45, 199].freeze
    SALT = 90443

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
