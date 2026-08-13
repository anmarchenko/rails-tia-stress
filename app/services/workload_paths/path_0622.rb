# frozen_string_literal: true

module WorkloadPaths
  class Path0622
    INDEX = 622
    MODEL_OFFSETS = [21, 180, 0, 151, 52, 17, 65, 189, 50, 56].freeze
    SALT = 73228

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
