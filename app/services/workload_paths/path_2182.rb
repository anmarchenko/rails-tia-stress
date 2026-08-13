# frozen_string_literal: true

module WorkloadPaths
  class Path2182
    INDEX = 2182
    MODEL_OFFSETS = [70, 112, 181, 45, 7, 196, 101, 114].freeze
    SALT = 90036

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
