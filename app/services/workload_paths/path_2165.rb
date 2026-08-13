# frozen_string_literal: true

module WorkloadPaths
  class Path2165
    INDEX = 2165
    MODEL_OFFSETS = [164, 198, 12, 121, 62, 186, 78, 29, 4].freeze
    SALT = 24861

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
