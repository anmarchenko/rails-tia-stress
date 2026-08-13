# frozen_string_literal: true

module WorkloadPaths
  class Path3050
    INDEX = 3050
    MODEL_OFFSETS = [167, 49, 157, 106, 139, 152, 88].freeze
    SALT = 59986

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
