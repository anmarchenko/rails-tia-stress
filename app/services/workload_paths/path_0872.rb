# frozen_string_literal: true

module WorkloadPaths
  class Path0872
    INDEX = 872
    MODEL_OFFSETS = [71, 27, 174, 59, 73, 4, 128, 148, 69, 192, 26].freeze
    SALT = 78810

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
