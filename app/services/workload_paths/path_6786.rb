# frozen_string_literal: true

module WorkloadPaths
  class Path6786
    INDEX = 6786
    MODEL_OFFSETS = [105, 37, 131, 66, 112, 94, 57, 189, 185, 39, 90, 184].freeze
    SALT = 83972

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
