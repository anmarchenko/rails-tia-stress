# frozen_string_literal: true

module WorkloadPaths
  class Path5933
    INDEX = 5933
    MODEL_OFFSETS = [93, 132, 64, 158, 174, 79, 23, 190, 10, 177, 68].freeze
    SALT = 85436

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
