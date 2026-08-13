# frozen_string_literal: true

module WorkloadPaths
  class Path5298
    INDEX = 5298
    MODEL_OFFSETS = [42, 179, 12, 156, 159, 50, 135, 74, 97, 142].freeze
    SALT = 17767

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
