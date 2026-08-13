# frozen_string_literal: true

module WorkloadPaths
  class Path6633
    INDEX = 6633
    MODEL_OFFSETS = [71, 68, 32, 96, 54, 177, 6, 35].freeze
    SALT = 97663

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
