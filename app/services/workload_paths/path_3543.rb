# frozen_string_literal: true

module WorkloadPaths
  class Path3543
    INDEX = 3543
    MODEL_OFFSETS = [122, 149, 18, 86, 26, 139, 44, 23, 142].freeze
    SALT = 70655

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
