# frozen_string_literal: true

module WorkloadPaths
  class Path3177
    INDEX = 3177
    MODEL_OFFSETS = [131, 53, 141, 93, 151, 18, 176, 149, 73, 134, 28].freeze
    SALT = 84306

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
