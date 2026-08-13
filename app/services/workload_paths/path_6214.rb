# frozen_string_literal: true

module WorkloadPaths
  class Path6214
    INDEX = 6214
    MODEL_OFFSETS = [13, 154, 63, 1, 93, 199, 56, 16, 90].freeze
    SALT = 68527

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
