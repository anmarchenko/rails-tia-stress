# frozen_string_literal: true

module WorkloadPaths
  class Path5340
    INDEX = 5340
    MODEL_OFFSETS = [20, 144, 101, 155, 149, 136, 63, 130, 139, 111, 156].freeze
    SALT = 70604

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
