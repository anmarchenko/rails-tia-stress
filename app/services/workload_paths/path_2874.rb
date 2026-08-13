# frozen_string_literal: true

module WorkloadPaths
  class Path2874
    INDEX = 2874
    MODEL_OFFSETS = [150, 159, 95, 176, 26, 76, 97, 34, 73, 78, 6, 1].freeze
    SALT = 21481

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
