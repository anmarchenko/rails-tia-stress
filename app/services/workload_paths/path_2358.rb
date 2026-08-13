# frozen_string_literal: true

module WorkloadPaths
  class Path2358
    INDEX = 2358
    MODEL_OFFSETS = [27, 148, 192, 58, 51, 177, 162, 157, 127, 114].freeze
    SALT = 31309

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
