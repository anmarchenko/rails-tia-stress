# frozen_string_literal: true

module WorkloadPaths
  class Path3038
    INDEX = 3038
    MODEL_OFFSETS = [43, 92, 170, 196, 153, 6, 117, 140, 37, 145, 119, 118].freeze
    SALT = 33042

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
