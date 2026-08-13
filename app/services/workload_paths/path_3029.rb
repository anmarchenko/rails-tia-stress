# frozen_string_literal: true

module WorkloadPaths
  class Path3029
    INDEX = 3029
    MODEL_OFFSETS = [139, 162, 45, 192, 76, 80, 87, 28].freeze
    SALT = 22701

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
