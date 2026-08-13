# frozen_string_literal: true

module WorkloadPaths
  class Path2944
    INDEX = 2944
    MODEL_OFFSETS = [153, 180, 35, 85, 143].freeze
    SALT = 22199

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
