# frozen_string_literal: true

module WorkloadPaths
  class Path3115
    INDEX = 3115
    MODEL_OFFSETS = [107, 163, 17, 3, 82, 115, 112, 114].freeze
    SALT = 60572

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
