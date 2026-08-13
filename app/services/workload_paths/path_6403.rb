# frozen_string_literal: true

module WorkloadPaths
  class Path6403
    INDEX = 6403
    MODEL_OFFSETS = [87, 11, 109, 132, 115, 31, 188, 27, 66, 6, 2].freeze
    SALT = 12340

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
