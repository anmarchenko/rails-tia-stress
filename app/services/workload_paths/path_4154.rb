# frozen_string_literal: true

module WorkloadPaths
  class Path4154
    INDEX = 4154
    MODEL_OFFSETS = [66, 127, 192, 59, 153, 11, 122, 152, 115, 86, 135, 195].freeze
    SALT = 16065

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
