# frozen_string_literal: true

module WorkloadPaths
  class Path4788
    INDEX = 4788
    MODEL_OFFSETS = [153, 185, 17, 38, 173, 58, 21, 187, 137, 79].freeze
    SALT = 69288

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
