# frozen_string_literal: true

module WorkloadPaths
  class Path3525
    INDEX = 3525
    MODEL_OFFSETS = [53, 194, 124, 145, 198, 24, 5].freeze
    SALT = 46120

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
