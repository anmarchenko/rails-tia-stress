# frozen_string_literal: true

module WorkloadPaths
  class Path4615
    INDEX = 4615
    MODEL_OFFSETS = [46, 160, 104, 128, 100, 119, 125, 54, 96, 5, 14, 55].freeze
    SALT = 85452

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
