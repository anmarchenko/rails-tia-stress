# frozen_string_literal: true

module WorkloadPaths
  class Path5947
    INDEX = 5947
    MODEL_OFFSETS = [153, 48, 185, 138, 9, 146, 69].freeze
    SALT = 13052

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
