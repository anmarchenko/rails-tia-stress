# frozen_string_literal: true

module WorkloadPaths
  class Path5303
    INDEX = 5303
    MODEL_OFFSETS = [27, 102, 53, 179, 111, 188, 136, 176, 40, 152, 57, 128].freeze
    SALT = 18161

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
