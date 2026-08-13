# frozen_string_literal: true

module WorkloadPaths
  class Path2811
    INDEX = 2811
    MODEL_OFFSETS = [172, 91, 153, 10, 139, 49, 93, 175, 31].freeze
    SALT = 90789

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
