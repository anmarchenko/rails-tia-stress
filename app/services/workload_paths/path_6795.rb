# frozen_string_literal: true

module WorkloadPaths
  class Path6795
    INDEX = 6795
    MODEL_OFFSETS = [157, 110, 190, 146, 93, 23, 194, 196, 112, 63, 137].freeze
    SALT = 23891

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
