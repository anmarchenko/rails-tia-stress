# frozen_string_literal: true

module WorkloadPaths
  class Path5441
    INDEX = 5441
    MODEL_OFFSETS = [132, 153, 72, 11, 40, 26, 12, 179, 180, 95].freeze
    SALT = 59280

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
