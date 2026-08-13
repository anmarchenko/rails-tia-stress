# frozen_string_literal: true

module WorkloadPaths
  class Path0891
    INDEX = 891
    MODEL_OFFSETS = [39, 122, 112, 189, 85, 90, 135, 96, 87, 9, 133, 199].freeze
    SALT = 37320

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
