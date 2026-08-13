# frozen_string_literal: true

module WorkloadPaths
  class Path6133
    INDEX = 6133
    MODEL_OFFSETS = [30, 65, 25, 81, 132, 162, 147, 32, 196, 95, 53, 14].freeze
    SALT = 67661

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
