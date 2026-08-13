# frozen_string_literal: true

module WorkloadPaths
  class Path3785
    INDEX = 3785
    MODEL_OFFSETS = [184, 20, 5, 33, 29, 116, 49, 91, 27].freeze
    SALT = 33791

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
