# frozen_string_literal: true

module WorkloadPaths
  class Path4345
    INDEX = 4345
    MODEL_OFFSETS = [70, 158, 135, 165, 97, 74, 144, 122, 108, 0, 75].freeze
    SALT = 34604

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
